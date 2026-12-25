# NOCA

[NVIDIA NOCA](https://github.com/NVIDIA/NOCA) (NVIDIA-Labs Open Computer Agent) is a
computer-use agent and CLI for desktop, browser and terminal workflows on isolated
target machines.

- License: Apache-2.0
- Status: NVIDIA Labs research / experimental project
- Written in Go
- Requires a model API key (for example an NVIDIA API key from <https://build.nvidia.com>)
- No iOS build, so the CLI cannot run on an iPhone/iPad itself. Use a macOS or Linux
  computer, or run it remotely through GitHub Actions.

## Install on a computer (official installer)

Linux and macOS only:

```sh
curl -fsSL "https://github.com/NVIDIA/NOCA/releases/download/v0.0.2/install.sh" | NOCA_INSTALL_VERSION="v0.0.2" sh
export PATH="$HOME/.local/bin:$PATH"
noca version
```

The installer verifies the downloaded archive against `checksums.txt` and copies the
`noca` binary to `~/.local/bin`.

This repository's [`install.sh`](install.sh) is a thin wrapper around the same command:

```sh
sh install.sh            # pinned v0.0.2
sh install.sh v0.0.2     # explicit tag
sh install.sh latest     # newest release
```

## Run it from the phone (GitHub Actions)

The workflow [`.github/workflows/noca.yml`](.github/workflows/noca.yml) installs NOCA
officially on `ubuntu-24.04`, runs `noca version` and `noca --help`, and tries the
optional agent-skill and gateway steps. Trigger it from the **Actions** tab with
**Run workflow**, or push a change to the workflow, `install.sh` or `README.md`.

## What a real task needs

Installing the CLI is not enough to run a task. A full run also needs:

- Docker (engine/daemon) on the host
- Cosign, for image signature verification
- The OpenShell gateway (`noca gateway start`)
- A target machine: a Multipass Ubuntu desktop VM (requires virtualization, which
  GitHub-hosted runners do not provide) or an SSH target
- The agent image `ghcr.io/nvidia/noca`
- A model API key (e.g. NVIDIA API key from <https://build.nvidia.com>) configured
  with `noca router provider` / `noca router route` commands

Quickstart: <https://github.com/NVIDIA/NOCA/blob/main/hosted_docs/docs/quickstart/index.mdx>
