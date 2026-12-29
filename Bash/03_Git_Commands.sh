
#!/bin/bash

echo "===== CaroWater Git Practice ====="

# Check current Git status
git status

# Check current branch
git branch

# View commit history
git log --oneline

# Add all modified files
git add .

# Commit changes
git commit -m "Updated CaroWater data engineering project"

# Push changes to GitHub
git push origin main

echo "===== Git Practice Completed ====="
