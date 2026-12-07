#!/bin/bash
# deploy.sh — One-command deploy for bwam perpetual site
# Usage: ./deploy.sh "your commit message"

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"

if [ -z "$1" ]; then
  echo "Usage: ./deploy.sh 'your commit message'"
  echo "Example: ./deploy.sh 'Add inspirations window after play closes'"
  exit 1
fi

echo "📁 Staging changes..."
git add index.html

# Check if there's anything to commit
if git diff --cached --quiet; then
  echo "⚠️  No changes to commit."
  exit 0
fi

echo "📝 Committing: $1"
git commit -m "$1"

echo "🚀 Pushing to GitHub..."
git push origin main

echo ""
echo "✅ Deployed! GitHub Pages will rebuild automatically."
echo "   Live site: https://6pt242j29j-lab.github.io/perpetual-site/"
echo "   Pages settings: https://github.com/6pt242j29j-lab/perpetual-site/settings/pages"