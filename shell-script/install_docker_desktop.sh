#!/usr/bin/env bash

set -euo pipefail

# 1. Install Homebrew if it's missing
if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# 2. Install Docker Desktop cask
echo "Installing Docker Desktop..."
brew install --cask docker

# 3. Launch Docker to trigger the initial setup and privileged access prompts
echo "Opening Docker to complete installation..."
open -a Docker

# 4. Wait for the Docker daemon to start before finishing
echo "Waiting for Docker to start..."
until docker info &>/dev/null; do
    printf "."
    sleep 2
done

echo -e "\nDocker is ready!"
docker --version