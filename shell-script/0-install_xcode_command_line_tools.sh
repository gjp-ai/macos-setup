#!/usr/bin/env bash

set -euo pipefail

SCRIPT_NAME=$(basename "$0")
PLACEHOLDER_FILE="/tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress"

log() {
	printf '[%s] %s\n' "$SCRIPT_NAME" "$1"
}

fail() {
	printf '[%s] ERROR: %s\n' "$SCRIPT_NAME" "$1" >&2
	exit 1
}

cleanup() {
	rm -f "$PLACEHOLDER_FILE"
}

require_macos() {
	if [[ "$(uname -s)" != "Darwin" ]]; then
		fail 'This script only supports macOS.'
	fi
}

clt_installed() {
	xcode-select -p >/dev/null 2>&1
}

detect_major_version() {
	sw_vers -productVersion | awk -F '.' '{print $1}'
}

find_clt_label() {
	softwareupdate --list 2>/dev/null \
		| awk -F 'Label: ' '/Label: Command Line Tools/ { print $2 }' \
		| tail -n 1
}

install_with_softwareupdate() {
	local label

	trap cleanup EXIT
	touch "$PLACEHOLDER_FILE"
	label=$(find_clt_label)

	if [[ -z "$label" ]]; then
		return 1
	fi

	log "Installing Xcode Command Line Tools package: $label"
	sudo softwareupdate --install "$label" --verbose
}

install_with_gui_prompt() {
	log 'Falling back to the Apple installer prompt.'
	xcode-select --install || true
	log 'Complete the GUI installation if prompted, then rerun this script to verify installation.'
}

main() {
	local major_version

	require_macos
	major_version=$(detect_major_version)
	log "Detected macOS major version: $major_version"

	if clt_installed; then
		log "Xcode Command Line Tools already installed at $(xcode-select -p)"
		exit 0
	fi

	if install_with_softwareupdate; then
		:
	else
		cleanup
		install_with_gui_prompt
	fi

	if [[ -d /Library/Developer/CommandLineTools ]]; then
		sudo xcode-select --switch /Library/Developer/CommandLineTools
	fi

	if clt_installed; then
		log "Xcode Command Line Tools installed successfully at $(xcode-select -p)"
		exit 0
	fi

	fail 'Xcode Command Line Tools installation could not be verified.'
}

main "$@"
