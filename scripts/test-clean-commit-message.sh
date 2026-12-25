#!/bin/sh
# SPDX-License-Identifier: LicenseRef-VOLNOSTI
set -eu

repo_root=$(git rev-parse --show-toplevel)
cleaner="$repo_root/scripts/clean-commit-message.sh"
hook="$repo_root/githooks/commit-msg"
if [ ! -f "$hook" ]; then
    hook="$repo_root/.githooks/commit-msg"
fi
[ -f "$hook" ] || { printf '%s\n' 'commit-msg hook is missing' >&2; exit 1; }

tmp_dir=$(mktemp -d "${TMPDIR:-/tmp}/pravda-message-test.XXXXXX")
message_file="$tmp_dir/message"
expected_file="$tmp_dir/expected"
cleanup() {
    rm -f "$message_file" "$expected_file"
    rmdir "$tmp_dir"
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM

printf '%s\n' 'subject' 'Co-authored-by: Junie <junie@jetbrains.com>' 'Co-authored-by: Claude Sonnet 5.5 <noreply@anthropic.com>' 'Co-authored-by: github-actions[bot] <41898282+github-actions[bot]@users.noreply.github.com>' 'Co-authored-by: sens-remint-bot <sens-remint-bot@users.noreply.github.com>' 'Co-authored-by: opencode-sens <opencode@local>' 'Co-authored-by: Ada Example <ada@example.org>' 'body' 'Generated with Claude Code' '🤖 Generated with [Claude Code](https://claude.com/claude-code)' > "$message_file"
printf '%s\n' 'subject' 'Co-authored-by: Ada Example <ada@example.org>' 'body' > "$expected_file"
sh "$cleaner" "$message_file"
cmp "$expected_file" "$message_file"

printf '%s\n' 'subject' 'Co-authored-by: Junie <junie@jetbrains.com>' 'Co-authored-by: Claude Sonnet 5.5 <noreply@anthropic.com>' 'Co-authored-by: github-actions[bot] <41898282+github-actions[bot]@users.noreply.github.com>' 'Co-authored-by: sens-remint-bot <sens-remint-bot@users.noreply.github.com>' 'Co-authored-by: opencode-sens <opencode@local>' 'Co-authored-by: Ada Example <ada@example.org>' 'body' > "$message_file"
sh "$hook" "$message_file"
cmp "$expected_file" "$message_file"

printf '%s\n' 'subject' 'Co-authored-by: github-actions[bot] <other@example.com>' 'Co-authored-by: Ada Example <ada@example.org>' 'body' > "$message_file"
printf '%s\n' 'subject' 'Co-authored-by: Ada Example <ada@example.org>' 'body' > "$expected_file"
sh "$cleaner" "$message_file"
cmp "$expected_file" "$message_file"

printf '%s\n' 'ordinary subject' '' 'ordinary body' > "$message_file"
cp "$message_file" "$expected_file"
sh "$cleaner" "$message_file"
cmp "$expected_file" "$message_file"

printf '%s\n' 'subject AHAPXICT' > "$message_file"
if sh "$hook" "$message_file" >/dev/null 2>&1; then
    printf '%s\n' 'commit-msg hook accepted AHAPXICT in the message' >&2
    exit 1
fi

printf '%s\n' 'commit-message cleaner tests passed'