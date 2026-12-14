#!/usr/bin/env bash
set -euo pipefail

if ! authselect current | grep -q with-fingerprint; then
    authselect enable-feature with-fingerprint
fi
