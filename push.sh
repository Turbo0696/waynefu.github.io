#!/usr/bin/env bash
# One-shot: configure git identity for this repo, then commit and push.
set -e

cd "$(dirname "$0")"

echo "--- configuring git identity (repo-local) ---"
git config user.name "Wayne Fu"
git config user.email "waynefu@umich.edu"

echo "--- current status ---"
git status

echo "--- staging all changes ---"
git add about.html style.css push.sh

echo "--- committing ---"
git commit -m "style: tighten About Latest column; make linked entry titles match plain titles"

echo "--- pushing to origin/main ---"
echo "(A browser window may open for GitHub authentication — click Authorize.)"
git push

echo "--- done ---"
git log --oneline -3
