#!/bin/bash

echo "Starting dev:ending process..."

# Update tasks.md
echo "Please ensure tasks.md is up-to-date with your current progress."
read -p "Press [Enter] when tasks.md has been updated..."

# Write handover document
echo "========================================="
echo "Writing handover.md for the next development phase."
echo "Please enter a brief summary of the changes made and any outstanding notes:"
read handover_notes
echo "$handover_notes" >> handover.md
echo "handover.md updated successfully."
echo "========================================="

# Archive the change if everything is complete / Push code to GitHub
echo "Staging changes for archive/push..."
git add .
read -p "Enter a commit message for these changes: " commit_msg
git commit -m "$commit_msg"

echo "Pushing code to GitHub..."
git push origin main

echo "Wrap-up complete. Project is successfully handed over!"
