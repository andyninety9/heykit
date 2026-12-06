#!/bin/sh
# Install the heykit CLI from GitHub Releases (macOS, Linux). No login needed:
#   curl -fsSL https://andyninety9.github.io/heykit/install.sh | sh
# Env:
#   HEYKIT_REPO     owner/repo (default andyninety9/heykit)
#   HEYKIT_VERSION  CLI version, e.g. 0.1.0 (default: the highest stable cli-v* release)
#   HEYKIT_BIN_DIR  install dir (default ~/.heykit/bin)
#   HEYKIT_API_URL  GitHub API root (default https://api.github.com); https, or this machine
#   GITHUB_TOKEN    optional; raises GitHub's limit for requests, as does a logged-in gh
# shellcheck disable=SC2020 # the tr calls do mean sets of characters
set -eu

# Everything is in functions and runs from the last line: a download that was cut off runs nothing.
die() { echo "heykit: $*" >&2; exit 1; }

main() {
  REPO="${HEYKIT_REPO:-andyninety9/heykit}"
  BIN_DIR="${HEYKIT_BIN_DIR:-$HOME/.heykit/bin}"
  api_root="${HEYKIT_API_URL:-https://api.github.com}"
  api_root="${api_root%/}"
  API="$api_root/repos/$REPO"

  # This server decides which program is installed. Only GitHub (or a test on this machine) gets
  # the user's login; everything else is asked without one.
  trusted=no
  proto='=https'
  case "$api_root" in
    *@*) die "HEYKIT_API_URL must be an address without a user name" ;;
    https://api.github.com) trusted=yes ;;
    https://*) ;;
    http://localhost | http://localhost[:/]* | http://127.0.0.1 | http://127.0.0.1[:/]*)
      trusted=yes
      proto='=http,https'
      ;;
    *) die "HEYKIT_API_URL must be an https address (plain http only for localhost)" ;;
  esac
  token=''
  if [ "$trusted" = yes ]; then token="${GITHUB_TOKEN:-}"; fi
  anonymous=yes

  case "$(uname -s)" in
    Darwin) os=darwin ;;
    Linux) os=linux ;;
    *) die "unsupported OS $(uname -s); use install.ps1 on Windows" ;;
  esac
  case "$(uname -m)" in
    arm64 | aarch64) arch=arm64 ;;
    x86_64 | amd64) arch=x64 ;;
    *) die "unsupported CPU $(uname -m)" ;;
  esac
  if [ "$os-$arch" = linux-arm64 ]; then die "linux arm64 is not built yet"; fi
  asset="heykit-$os-$arch"

  # get <accept> <path> <file> [curl options]
  get() {
    accept=$1 path=$2 file=$3
    shift 3
    # One Accept header only: with two, GitHub ignores octet-stream.
    curl -fsSL --proto "$proto" --proto-redir "$proto" -H "Accept: $accept" "$@" \
      -o "$file" "$API$path" 2>"$tmp/curl-error"
  }

  # fetch <accept> <path> <file>: with the token, then without, and gh with its own login last.
  # What did not work for one file is not tried again for the next.
  fetch() {
    if [ -n "$token" ]; then
      if get "$1" "$2" "$3" -H "Authorization: Bearer $token"; then return 0; fi
      token=''
    fi
    if [ "$anonymous" = yes ] && get "$1" "$2" "$3"; then return 0; fi
    if [ "$trusted" = yes ] && command -v gh >/dev/null 2>&1 && (
      unset GITHUB_TOKEN GH_TOKEN
      GH_HOST=github.com gh api -H "Accept: $1" "repos/$REPO$2" >"$3" 2>/dev/null
    ); then
      anonymous=no
      return 0
    fi
    cat "$tmp/curl-error" >&2
    return 1
  }

  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  : >"$tmp/curl-error"
  hint="check your connection and the name; GitHub also limits requests without a login, so try again later, set GITHUB_TOKEN or run 'gh auth login'"

  if [ -n "${HEYKIT_VERSION:-}" ]; then
    tag="cli-v$HEYKIT_VERSION"
  else
    # All products share the repo, so pick the highest stable cli-vX.Y.Z, not the newest release.
    fetch application/vnd.github+json "/releases?per_page=100" "$tmp/releases.json" ||
      die "cannot list the releases of $REPO ($hint)"
    tr ',{}' '\n\n\n' <"$tmp/releases.json" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' >"$tmp/tags"
    version=$(sed -n 's/^cli-v\([0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\)$/\1/p' "$tmp/tags" |
      sort -t. -k1,1n -k2,2n -k3,3n | tail -n 1)
    [ -n "$version" ] || die "no cli-v* release found in $REPO ($hint)"
    tag="cli-v$version"
  fi

  echo "heykit: downloading $asset ($tag)"
  fetch application/vnd.github+json "/releases/tags/$tag" "$tmp/release.json" ||
    die "cannot read release $tag of $REPO ($hint)"
  for name in "$asset" SHA256SUMS; do
    # In each asset object the API puts "url" (which ends in the id) before "name".
    id=$(tr ',{}' '\n\n\n' <"$tmp/release.json" | awk -v want="\"$name\"" '
      match($0, /releases\/assets\/[0-9]+"/) { id = substr($0, RSTART + 16, RLENGTH - 17) }
      /"name":/ && index($0, want) && !found { found = id }
      END { print found }')
    [ -n "$id" ] || die "asset $name is missing in $tag"
    fetch application/octet-stream "/releases/assets/$id" "$tmp/$name" || die "cannot download $name"
  done

  expected=$(awk -v want="$asset" '$2 == want || $2 == "*" want { print $1 }' "$tmp/SHA256SUMS")
  if command -v sha256sum >/dev/null 2>&1; then
    actual=$(sha256sum "$tmp/$asset" | awk '{ print $1 }')
  else
    actual=$(shasum -a 256 "$tmp/$asset" | awk '{ print $1 }')
  fi
  if [ -z "$expected" ] || [ "$expected" != "$actual" ]; then die "checksum mismatch for $asset"; fi

  # Replace by rename, so a running heykit keeps its file.
  mkdir -p "$BIN_DIR"
  chmod 755 "$tmp/$asset"
  cp -p "$tmp/$asset" "$BIN_DIR/.heykit.new.$$"
  if [ "$os" = darwin ]; then
    xattr -d com.apple.quarantine "$BIN_DIR/.heykit.new.$$" 2>/dev/null || true
  fi
  if ! installed=$("$BIN_DIR/.heykit.new.$$" version); then
    rm -f "$BIN_DIR/.heykit.new.$$"
    die "the downloaded $asset does not start on this machine; nothing was changed"
  fi
  mv -f "$BIN_DIR/.heykit.new.$$" "$BIN_DIR/heykit"
  ln -sf heykit "$BIN_DIR/hk"

  echo "heykit: installed $(echo "$installed" | head -n 1) in $BIN_DIR"
  case ":$PATH:" in
    *":$BIN_DIR:"*) ;;
    *) echo "heykit: add to your shell profile:  export PATH=\"$BIN_DIR:\$PATH\"" ;;
  esac
  echo "heykit: next, run  heykit onboard"
}

# Standard input is this script itself when it is piped into sh, so nothing may read it.
main </dev/null
