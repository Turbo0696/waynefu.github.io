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
git add about.html index.html latest.html business-survival-rates.html china-national-sword.html cybertruck-after-discontinuation.html industry.html journal.html journal2.html journal3.html publications.html repairability-trend.html research.html spl-ranking-rule.html teaching.html work.html push.sh

echo "--- committing ---"
git commit -m "feat(nav): remove Latest from menu, make About the default page, move feed to latest.html"

echo "--- pushing to origin/main ---"
echo "(A browser window may open for GitHub authentication — click Authorize.)"
git push

echo "--- done ---"
git log --oneline -3
