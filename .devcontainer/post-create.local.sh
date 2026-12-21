#!/usr/bin/env bash
# Project-specific Codespace steps for anisotropic-biot-tensor (run by post-create.sh).
set -euo pipefail
# Codespaces are for infrastructure and reproduction, not manuscript edits.
git config --local research.manuscriptFreeze true
python3 .agent/shared/tools/research_project.py check
printf '\nProject targets: make check, make site, make paper (needs make supplement inputs).\n'
