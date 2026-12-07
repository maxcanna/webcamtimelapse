#!/usr/bin/env bash
# Raises the patch version. Used by pr_version_bump.yml and by Renovate (postUpgradeTasks),
# so that the pull request of Renovate is already bumped.
set -euo pipefail

IFS=. read -r major minor patch < internal/constants/VERSION
echo "$major.$minor.$((patch + 1))" > internal/constants/VERSION
