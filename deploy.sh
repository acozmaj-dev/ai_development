#!/bin/bash

# AI Development - Deployment Script
# This script builds and deploys the website to GitHub Pages

set -e

echo "🚀 AI Development Deployment Script"
echo "===================================="
echo ""

# Check if we're in the right directory
if [ ! -f "index.html" ]; then
    echo "❌ Error: index.html not found. Please run this script from the project root directory."
    exit 1
fi

echo "📁 Current directory: $(pwd)"
echo ""

# Check for Git
if ! command -v git &> /dev/null; then
    echo "❌ Error: Git is not installed. Please install Git first."
    exit 1
fi

echo "✅ Git is installed"

# Check if there are any changes to commit
if [ -n "$(git status --porcelain)" ]; then
    echo "⚠️  There are uncommitted changes. Please commit them first."
    echo ""
    echo "To commit changes:"
    echo "  git add ."
    echo "  git commit -m 'Your message'"
    echo ""
    echo "Or to discard changes:"
    echo "  git checkout ."
    exit 1
fi

echo "✅ No uncommitted changes"

# Check if we're on the gh-pages branch
current_branch=$(git rev-parse --abbrev-ref HEAD)
echo "📌 Current branch: $current_branch"

if [ "$current_branch" != "gh-pages" ]; then
    echo "⚠️  You're not on the gh-pages branch. Switching to gh-pages..."
    git checkout gh-pages
fi

echo "✅ Now on gh-pages branch"

# Check for uncommitted changes after checkout
if [ -n "$(git status --porcelain)" ]; then
    echo "⚠️  There are uncommitted changes on gh-pages branch."
    echo ""
    echo "To commit changes:"
    echo "  git add ."
    echo "  git commit -m 'Your message'"
    exit 1
fi

echo "✅ gh-pages branch is clean"

# Check if there are any new files or changes
if [ -n "$(git status --porcelain)" ]; then
    echo ""
    echo "📝 Changes detected:"
    git status --short
    echo ""
    read -p "Do you want to commit and push these changes? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git add .
        git commit -m "Update website files"
        git push origin gh-pages
        echo ""
        echo "✅ Deployment successful! Your website is now live."
        echo ""
        echo "🌐 View your website at:"
        echo "   https://acozmaj-dev.github.io/ai_development/"
    else
        echo "Deployment cancelled."
        exit 0
    fi
else
    echo ""
    echo "✅ Everything is up to date!"
    echo ""
    echo "🌐 Your website is live at:"
    echo "   https://acozmaj-dev.github.io/ai_development/"
    echo ""
    echo "To make changes:"
    echo "  1. Edit the files in this repository"
    echo "  2. Commit your changes: git add . && git commit -m 'Your message'"
    echo "  3. Push to gh-pages: git push origin gh-pages"
    echo ""
    echo "Or use GitHub Actions for automatic deployment (push to main branch)."
fi

echo ""
echo "===================================="
echo "Deployment complete! 🎉"
