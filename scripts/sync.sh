#!/bin/sh
# Copies skills/shared-* into every repo listed in repos.txt and opens a
# merge request there. Run from the root of quant-agent-hub.
set -eu

HUB_DIR=$(pwd)
BASE_URL="${SYNC_BASE_URL:-https://oauth2:${SYNC_TOKEN}@${CI_SERVER_HOST}}"
VERSION="${CI_COMMIT_SHORT_SHA:-$(git rev-parse --short HEAD)}"
BRANCH="sync/quant-agent-hub"
TITLE="Sync shared skills from quant-agent-hub@$VERSION"
WORK=$(mktemp -d)

export GIT_AUTHOR_NAME="quant-agent-hub sync" GIT_AUTHOR_EMAIL="quant-agent-hub@noreply.invalid"
export GIT_COMMITTER_NAME="$GIT_AUTHOR_NAME" GIT_COMMITTER_EMAIL="$GIT_AUTHOR_EMAIL"

sync_repo() {
  dir="$WORK/$(echo "$1" | tr '/' '_')"
  git clone --quiet --depth 1 "$BASE_URL/$1.git" "$dir" &&
    cd "$dir" &&
    target=$(git symbolic-ref --short HEAD) &&
    git checkout --quiet -B "$BRANCH" &&
    mkdir -p .github/skills &&
    rm -rf .github/skills/shared-* &&
    cp -r "$HUB_DIR"/skills/shared-* .github/skills/ &&
    git add -A .github/skills || return 1

  if git diff --cached --quiet; then
    echo "  already up to date"
    return 0
  fi

  echo "$VERSION" > .github/skills/.shared-version &&
    git add .github/skills/.shared-version &&
    git commit --quiet -m "$TITLE" &&
    git push --quiet --force origin "$BRANCH" \
      -o merge_request.create \
      -o "merge_request.target=$target" \
      -o "merge_request.title=$TITLE" \
      -o merge_request.merge_when_pipeline_succeeds \
      -o merge_request.remove_source_branch &&
    echo "  merge request opened or updated"
}

failed=""
for repo in $(sed -e 's/#.*//' repos.txt); do
  echo "$repo"
  ( sync_repo "$repo" ) || failed="$failed $repo"
done

if [ -n "$failed" ]; then
  echo "FAILED:$failed"
  exit 1
fi
