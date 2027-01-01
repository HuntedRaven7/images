#!/usr/bin/env bash
set -euo pipefail
# Install base+variant lists from Arch + bind-mounted /repo local repo.
# Package lists migrate from Fristad build_files/; fail loudly until then.
echo "package lists not migrated yet (images#1)" >&2; exit 1
