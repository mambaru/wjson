#!/bin/bash
set -euo pipefail

sudo locale-gen ru_RU
sudo locale-gen ru_RU.UTF-8
sudo update-locale

sudo apt-get update
sudo apt-get install -y --no-install-recommends lcov doxygen valgrind

if [[ "${GITHUB_REPOSITORY:-}" == *"prefixdb"* ]] || [[ "${GITHUB_REPOSITORY:-}" == *"btp"* ]]; then
  sudo apt-get install -y --no-install-recommends \
    libsnappy-dev \
    zlib1g-dev \
    libbz2-dev \
    liblz4-dev \
    libzstd-dev
fi
