#!/usr/bin/env bash
##
# Take a visual regression snapshot of the current branch and compare it
# against the snapshot of a base branch.
#
# Usage: scripts/custom/vr-compare.sh <base-branch>
#
# The snapshot id is the current branch name with slashes turned into hyphens
# (feature/foo → feature-foo). When run on the base branch itself the script
# only (re)takes the base snapshot — there is nothing to compare against.
#
# Host-run: needs vr-drupal on the PATH
# (npm install -g @richardgaunt/visual-regression-for-drupal).
#
# Environment:
#   VR_PROJECT  vr-drupal project under .visual-regression/ (civictheme-local).
#

set -euo pipefail

VR_BASE="${1:-}"
VR_PROJECT="${VR_PROJECT:-civictheme-local}"
VR_SETS_DIR=".visual-regression/${VR_PROJECT}/screenshot-sets/sets"

if [ -z "${VR_BASE}" ]; then
  echo "Usage: $0 <base-branch>" >&2
  exit 2
fi

if ! command -v vr-drupal > /dev/null 2>&1; then
  echo "vr-drupal is not installed. Run: npm install -g @richardgaunt/visual-regression-for-drupal" >&2
  exit 1
fi

branch="$(git rev-parse --abbrev-ref HEAD)"
if [ "${branch}" = "HEAD" ]; then
  echo "Detached HEAD — check out a branch first so the snapshot can be named." >&2
  exit 1
fi

snapshot_id="${branch//\//-}"
base_id="${VR_BASE//\//-}"

echo "Taking snapshot \"${snapshot_id}\" (project: ${VR_PROJECT})..."
vr-drupal take "${VR_PROJECT}" --id "${snapshot_id}" --overwrite --no-interactive

if [ "${snapshot_id}" = "${base_id}" ]; then
  echo "On ${VR_BASE}: base snapshot \"${base_id}\" updated. Nothing to compare."
  exit 0
fi

if [ ! -d "${VR_SETS_DIR}/${base_id}" ]; then
  echo "No \"${base_id}\" snapshot found in ${VR_SETS_DIR}." >&2
  echo "Check out ${VR_BASE}, rebuild the site, and run this command there first." >&2
  exit 1
fi

vr-drupal compare "${VR_PROJECT}" --source "${base_id}" --target "${snapshot_id}" --no-interactive --open
