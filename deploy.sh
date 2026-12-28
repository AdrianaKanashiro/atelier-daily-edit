#!/usr/bin/env bash
set -euo pipefail
python3 /tmp/build_encrypted_pages.py
cd /home/antigravity/atelier-pages
git add -A
git commit -m "chore: update encrypted ATELIER vault ($(date +%Y-%m-%d_%H:%M))" || true
git push origin main
