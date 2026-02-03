#!/bin/bash
set -e

echo "🔧 Initializing GitHub Wiki for hitorro-all..."

# Initialize git repo
git init
git config user.name "$(git config --global user.name)"
git config user.email "$(git config --global user.email)"

# Add all markdown files
git add *.md

# Create initial commit
git commit -m "Initial wiki import from generated_docs

- Imported 120+ documentation files
- Converted INDEX.md to Home.md
- Ready for GitHub wiki
"

# Add remote (wiki repository)
git remote add origin git@github.com:geekychris/hitorro-all.wiki.git

# Push to wiki
echo "📤 Pushing to GitHub wiki..."
git push -u origin master

echo "✅ Wiki successfully populated!"
echo ""
echo "🌐 View your wiki at:"
echo "   https://github.com/geekychris/hitorro-all/wiki"
