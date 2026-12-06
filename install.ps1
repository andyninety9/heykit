# Install the heykit CLI from GitHub Releases (Windows x64, Windows PowerShell 5.1 or newer).
# No login needed:
#   irm https://andyninety9.github.io/heykit/install.ps1 | iex
# or, from a file:
#   powershell -ExecutionPolicy Bypass -File .\install.ps1
# Env: HEYKIT_REPO, HEYKIT_VERSION, HEYKIT_BIN_DIR, HEYKIT_NO_MODIFY_PATH, HEYKIT_API_URL,
#      GITHUB_TOKEN (optional; raises GitHub's limit for requests, as does a logged-in gh)

# One block, because "iex" runs this in the user's own session: its variables, functions and
# preferences end with the block, errors are thrown (never "exit", which would close the window),
# and a download that was cut off does not parse, so it runs nothing.
& {
  $ErrorActionPreference = 'Stop'
  $ProgressPreference = 'SilentlyContinue'
  $Tls = [Net.ServicePointManager]::SecurityProtocol
  try {
    [Net.ServicePointManager]::SecurityProtocol = $Tls -bor [Net.SecurityProtocolType]::Tls12

    $Repo = if ($env:HEYKIT_REPO) { $env:HEYKIT_REPO } else { 'andyninety9/heykit' }
    $BinDir = if ($env:HEYKIT_BIN_DIR) { $env:HEYKIT_BIN_DIR } else { Join-Path $env:USERPROFILE '.heykit\bin' }
    $Asset = 'heykit-windows-x64.exe'
    $ApiRoot = if ($env:HEYKIT_API_URL) { $env:HEYKIT_API_URL.TrimEnd('/') } else { 'https://api.github.com' }
    $Api = "$ApiRoot/repos/$Repo"
    $Local = @('localhost', '127.0.0.1', '[::1]')
    function Test-Safe([Uri]$Url) {
      return $Url.IsAbsoluteUri -and -not $Url.UserInfo -and
        ($Url.Scheme -eq 'https' -or ($Url.Scheme -eq 'http' -and $Local -contains $Url.Host))
    }
    # This server decides which program is installed. Only GitHub (or a test on this machine) gets
    # the user's login; everything else is asked without one.
    $Root = $ApiRoot -as [Uri]
    if (-not $Root -or -not (Test-Safe $Root)) {
      throw 'heykit: HEYKIT_API_URL must be an https address without a user name (plain http only for localhost)'
    }
    $Trusted = $ApiRoot -eq 'https://api.github.com' -or $Local -contains $Root.Host
    # What did not work for one file is not tried again for the next.
    $Access = @{ Token = if ($Trusted) { $env:GITHUB_TOKEN } else { '' }; Anonymous = $true; Error = '' }
    $Hint = "check your connection and the name; GitHub also limits requests without a login, so try again later, set GITHUB_TOKEN or run 'gh auth login'"

    # gh with its own login for github.com, whatever else is set. Returns whether it worked.
    function Invoke-Gh([string[]]$Arguments, [string]$OutFile) {
      if (-not $Trusted -or -not (Get-Command gh -ErrorAction SilentlyContinue)) { return $false }
      # In 5.1, text a program writes to stderr becomes a terminating error under 'Stop'.
      $ErrorActionPreference = 'Continue'
      $Saved = @{ GH_HOST = $env:GH_HOST; GITHUB_TOKEN = $env:GITHUB_TOKEN; GH_TOKEN = $env:GH_TOKEN }
      try {
        $env:GH_HOST = 'github.com'; $env:GITHUB_TOKEN = $null; $env:GH_TOKEN = $null
        $Text = @($null | & gh @Arguments 2>$null) # its input is closed, so it never waits for an answer
        $Worked = $LASTEXITCODE -eq 0
      } finally {
        foreach ($Name in $Saved.Keys) { Set-Item "Env:$Name" $Saved[$Name] -ErrorAction SilentlyContinue }
      }
      if ($Worked -and $OutFile) { [IO.File]::WriteAllText($OutFile, ($Text -join "`n")) }
      return $Worked
    }
    # Not Get-FileHash: 5.1 cannot find it when it was started from PowerShell 7.
    function Get-Sha256([string]$Path) {
      $Sha = [Security.Cryptography.SHA256]::Create()
      $Stream = [IO.File]::OpenRead($Path)
      try { return ([BitConverter]::ToString($Sha.ComputeHash($Stream)) -replace '-', '').ToLower() }
      finally { $Stream.Dispose(); $Sha.Dispose() }
    }
    # Saves a URL to a file. Follows redirects itself: the token stays with the first host, and no
    # step may be plain http.
    function Save-Url([Uri]$Start, [string]$Accept, [string]$Token, [string]$File) {
      $Url = $Start
      foreach ($Step in 0..5) {
        $Request = [Net.WebRequest]::Create($Url)
        $Request.AllowAutoRedirect = $false
        $Request.UserAgent = 'heykit-installer'
        $Request.Accept = $Accept
        $Request.Timeout = 60000
        if ($Token -and $Url.Authority -eq $Start.Authority -and $Url.Scheme -eq $Start.Scheme) {
          $Request.Headers['Authorization'] = "Bearer $Token"
        }
        $Response = $Request.GetResponse()
        try {
          $Location = $Response.Headers['Location']
          if ([int]$Response.StatusCode -lt 300 -or -not $Location) {
            $In = $Response.GetResponseStream()
            $Out = [IO.File]::Create($File)
            try { $In.CopyTo($Out) } finally { $Out.Dispose(); $In.Dispose() }
            return
          }
        } finally { $Response.Dispose() }
        $Url = New-Object Uri $Url, $Location
        if (-not (Test-Safe $Url)) { throw "$($Start.Host) redirects to $($Url.Host), which is not https" }
      }
      throw "$($Start.Host) redirects too many times"
    }
    # Gets an API path into a file: with the token, then without. Returns whether it worked.
    function Get-Api([string]$Accept, [string]$Path, [string]$File) {
      foreach ($Token in @(if ($Access.Token) { $Access.Token }; '')) {
        if (-not $Token -and -not $Access.Anonymous) { continue }
        try { Save-Url "$Api$Path" $Accept $Token $File; return $true } catch {
          $Access.Error = $_.Exception.GetBaseException().Message
          if ($Token) { $Access.Token = '' }
        }
      }
      return $false
    }

    $Tmp = Join-Path ([IO.Path]::GetTempPath()) ("heykit-" + [Guid]::NewGuid())
    New-Item -ItemType Directory -Path $Tmp | Out-Null
    try {
      $Json = 'application/vnd.github+json'
      if ($env:HEYKIT_VERSION) {
        $Tag = "cli-v$($env:HEYKIT_VERSION)"
      } else {
        # All products share the repo, so pick the highest stable cli-vX.Y.Z, not the newest release.
        $List = Join-Path $Tmp 'releases.json'
        if (-not (Get-Api $Json '/releases?per_page=100' $List)) {
          if (-not (Invoke-Gh @('api', "repos/$Repo/releases?per_page=100") $List)) {
            throw "heykit: cannot list the releases of $Repo ($($Access.Error); $Hint)"
          }
          $Access.Anonymous = $false
        }
        $Version = [regex]::Matches([IO.File]::ReadAllText($List), '"tag_name":\s*"cli-v(\d+\.\d+\.\d+)"') |
          ForEach-Object { [version]$_.Groups[1].Value } | Sort-Object | Select-Object -Last 1
        if (-not $Version) { throw "heykit: no cli-v* release found in $Repo ($Hint)" }
        $Tag = "cli-v$Version"
      }
      Write-Host "heykit: downloading $Asset ($Tag)"
      $File = Join-Path $Tmp 'release.json'
      $Got = Get-Api $Json "/releases/tags/$Tag" $File
      if ($Got) {
        $Release = [IO.File]::ReadAllText($File) | ConvertFrom-Json
        foreach ($Name in @($Asset, 'SHA256SUMS')) {
          $A = $Release.assets | Where-Object { $_.name -eq $Name }
          if (-not $A) { throw "heykit: asset $Name is missing in $Tag" }
          $Got = $Got -and (Get-Api 'application/octet-stream' "/releases/assets/$($A.id)" (Join-Path $Tmp $Name))
        }
      }
      if (-not $Got) {
        # Not "gh api" here: PowerShell would damage a binary on its way to the file.
        Remove-Item (Join-Path $Tmp $Asset), (Join-Path $Tmp 'SHA256SUMS') -ErrorAction SilentlyContinue
        if (-not (Invoke-Gh @('release', 'download', $Tag, '-R', $Repo, '-p', $Asset, '-p', 'SHA256SUMS', '-D', $Tmp))) {
          throw "heykit: cannot read release $Tag of $Repo ($($Access.Error); $Hint)"
        }
      }
      $Line = Get-Content (Join-Path $Tmp 'SHA256SUMS') | Where-Object { $_ -match "\s\*?$([regex]::Escape($Asset))$" } | Select-Object -First 1
      $Expected = if ($Line) { ($Line -split '\s+')[0] } else { '' }
      $Actual = Get-Sha256 (Join-Path $Tmp $Asset)
      if (-not $Expected -or $Expected -ne $Actual) { throw "heykit: checksum mismatch for $Asset" }

      New-Item -ItemType Directory -Force -Path $BinDir | Out-Null
      $Exe = Join-Path $BinDir 'heykit.exe'
      Get-ChildItem -Path $BinDir -Filter 'heykit.exe.old-*' | Remove-Item -Force -ErrorAction SilentlyContinue
      # A running .exe cannot be overwritten, but it can be renamed.
      $Old = $null
      if (Test-Path $Exe) {
        $Old = "$Exe.old-$([DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds())"
        Move-Item $Exe $Old
      }
      try { Copy-Item (Join-Path $Tmp $Asset) $Exe } catch {
        if ($Old) { Move-Item $Old $Exe -Force }
        throw
      }
      if ($Old) { Remove-Item $Old -Force -ErrorAction SilentlyContinue }
      # A wrapper, not a copy: self-update replaces heykit.exe only.
      Set-Content -Path (Join-Path $BinDir 'hk.cmd') -Value '@"%~dp0heykit.exe" %*' -Encoding Ascii
    } finally {
      Remove-Item -Recurse -Force $Tmp -ErrorAction SilentlyContinue
    }

    if (-not $env:HEYKIT_NO_MODIFY_PATH) {
      $UserPath = [Environment]::GetEnvironmentVariable('Path', 'User')
      if (-not ("$UserPath" -split ';' | Where-Object { $_ -eq $BinDir })) {
        [Environment]::SetEnvironmentVariable('Path', (@($BinDir, $UserPath) | Where-Object { $_ }) -join ';', 'User')
        Write-Host "heykit: added $BinDir to your user PATH (open a new terminal)"
      }
    }
    Write-Host "heykit: installed $Tag in $BinDir. Next, run: heykit onboard"
  } finally {
    [Net.ServicePointManager]::SecurityProtocol = $Tls
  }
}
