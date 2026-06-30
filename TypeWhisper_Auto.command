#!/usr/bin/env bash
# Thư mục chứa code của bạn
PROJECT_DIR="/Users/keira/Documents/GitHub/Projects/TypeWhisper-Nhi"

clear
echo "=========================================================="
echo "      TypeWhisper to Obsidian Automation Client"
echo "=========================================================="
echo ""

cd "$PROJECT_DIR"
./venv/bin/python3 auto_transcribe.py "$@"
