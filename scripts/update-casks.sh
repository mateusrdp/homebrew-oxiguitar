#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Mateus Rocha de Paula and the OxiGuitar contributors
#
# Sets the version and sha256 of every cask to those of its repository's
# latest published release (never a draft or a pre-release). A cask has the
# name of its repository, so a new plugin needs only its file in Casks/.
#
# Usage: scripts/update-casks.sh
set -euo pipefail

cd "$(dirname "$0")/.."

for cask in Casks/*.rb; do
    name="$(basename "$cask" .rb)"
    # SHA256SUMS names every file with its version, so this one small download
    # gives both, with no GitHub API call and no token.
    sums="$(curl -fsSL --retry 5 "https://github.com/mateusrdp/$name/releases/latest/download/SHA256SUMS")"
    if [[ ! "$sums" =~ ([0-9a-f]{64})\ [\ *][A-Za-z-]+-([0-9]+\.[0-9]+\.[0-9]+)-macos-universal\.(dmg|zip) ]]; then
        echo "::error::$name's latest release has no macOS file in its SHA256SUMS"
        exit 1
    fi
    sum="${BASH_REMATCH[1]}"
    version="${BASH_REMATCH[2]}"
    sed -i.old -E \
        -e "s/^  version \".*\"\$/  version \"$version\"/" \
        -e "s/^  sha256 \".*\"\$/  sha256 \"$sum\"/" "$cask"
    rm "$cask.old"
    echo "$name $version"
done
