#!/bin/sh
# Pull the latest portfolio from GitHub and rebuild. Run on the VPS.
set -e
cd "$(dirname "$0")/.."
git pull --ff-only
docker compose -f deploy/compose.yaml up -d --build
