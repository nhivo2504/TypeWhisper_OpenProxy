#!/usr/bin/env bash
# Thư mục chứa code (tự động nhận diện)
PROJECT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

clear
echo "=========================================================="
echo "      TypeWhisper to Obsidian Automation Client"
echo "=========================================================="
echo ""

cd "$PROJECT_DIR"
./venv/bin/python3 auto_transcribe.py "$@"
