#!/bin/bash

echo "Starting dev:start process..."

# Pull code from GitHub
echo "Pulling latest code from GitHub..."
git pull origin main

# Read the handover document
echo "========================================="
echo "Handover Document (handover.md):"
echo "========================================="
if [ -f "handover.md" ]; then
    cat handover.md
else
    echo "No handover.md found."
    echo "Welcome to the new project phase." > handover.md
fi
echo "========================================="

# Initialize openspec
echo "Running openspec init..."
# Assuming openspec is available in the environment
openspec init

# Suggest next actions
echo "========================================="
echo "Suggested Next Actions:"
echo "1. Review the handover.md notes above carefully."
echo "2. Check tasks.md for current outstanding tasks."
echo "3. Begin development based on the updated priorities."
echo "========================================="
