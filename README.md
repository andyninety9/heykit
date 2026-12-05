<p align="center">
  <img src="https://andyninety9.github.io/heykit/icon.png" width="96" alt="HeyKit icon">
</p>

<h1 align="center">HeyKit</h1>

<p align="center">
  A working process for Claude Code: skills, agents and hooks you install with one command,<br>
  and a desktop app where you approve what the agents propose.
</p>

<p align="center">
  <a href="https://andyninety9.github.io/heykit/">Website</a> ·
  <a href="https://github.com/andyninety9/heykit/releases">Releases</a> ·
  <a href="https://github.com/andyninety9/heykit/issues">Issues</a>
</p>

![HeyKit Desktop: the project overview with the agent line, open tasks and a chat with the project manager agent](https://andyninety9.github.io/heykit/images/overview.webp)

## What you get

- **A kit for software work.** Twelve slash commands that cover a change from a vague request to a ready pull request.
- **Your own command names.** `/hey-plan` by default; change the prefix once and everything follows.
- **Installs you can undo.** Every change is previewed and snapshotted.
- **A desktop app on top of plain files.** Agents propose changes; you approve, edit or reject them.

HeyKit works with [Claude Code](https://code.claude.com/docs) and needs no extra account or API key.

## Install

The CLI, with npm:

```sh
npm install -g heykit
heykit onboard
```

Or without npm. macOS and Linux x64:

```sh
curl -fsSL https://andyninety9.github.io/heykit/install.sh | sh
```

Windows (PowerShell):

```powershell
irm https://andyninety9.github.io/heykit/install.ps1 | iex
```

The Desktop app for macOS (Apple silicon, Intel) and Windows is on the [website](https://andyninety9.github.io/heykit/#desktop), with a SHA-256 for each file. The builds are not signed with a developer certificate yet; the website shows the extra step for the first start.

## What is in this repository

This repository holds what HeyKit publishes, not its source code, which is not public:

- [Releases](https://github.com/andyninety9/heykit/releases): the CLI binaries, the Desktop installers, the kit archives and `SHA256SUMS` files. Tags are `cli-v*`, `desktop-v*`, `engineer-v*` and `presales-ai-v*`.
- `kits/`: the published kits (Markdown and YAML). `heykit onboard` and `heykit update` read them from here.

## Support

Found a problem or have a question? [Open an issue](https://github.com/andyninety9/heykit/issues).

## License

[MIT](LICENSE)
