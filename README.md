# macos-setup

Automated macOS setup scripts for developer tooling.

These scripts are designed for modern macOS releases, including macOS 26.

## Prerequisites

- macOS
- Internet access
- A user account with `sudo` access

## Script List

- `shell-script/0-install_xcode_command_line_tools.sh`
	- Installs Xcode Command Line Tools.
	- Uses `softwareupdate` when possible and falls back to the GUI installer prompt.
- `shell-script/1_install_homebrew.sh`
	- Installs Homebrew and configures shell environment in `~/.zprofile`.
- `shell-script/install_python_uv.sh`
	- Installs `uv` using Homebrew when available, otherwise official installer.
- `shell-script/install_jdk21.sh`
	- Installs OpenJDK 21 through Homebrew and configures `JAVA_HOME`.
- `shell-script/install_nvm.sh`
	- Installs `nvm`, then installs and sets default Node.js major version 24.
- `shell-script/install_docker_desktop.sh`
	- Installs Docker Desktop with Homebrew Cask and launches Docker.

## Recommended Order

Run from repository root:

```bash
./shell-script/0-install_xcode_command_line_tools.sh
./shell-script/1_install_homebrew.sh
./shell-script/install_python_uv.sh
./shell-script/install_jdk21.sh
./shell-script/install_nvm.sh
./shell-script/install_docker_desktop.sh
```

## Quick Verification

```bash
xcode-select -p
brew --version
uv --version
java -version
javac -version
node --version
npm --version
docker --version
```

## Notes

- Most scripts are idempotent and can be rerun safely.
- Some steps require `sudo`.
- For shell profile changes to apply, open a new terminal or run:

```bash
source ~/.zprofile
```
