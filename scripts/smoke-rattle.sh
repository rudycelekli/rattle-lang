#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ ! -x "$root/rattle/build/rattle" ]]; then
  echo 'Build the Rattle compiler first with scripts/bootstrap-linux.sh.' >&2
  exit 1
fi
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT
printf 'Rattle smoke test\nSecond line\n' > "$tmp/input"
cd "$root/rattle"
bazel run --lockfile_mode=error //tests/programs/cat < "$tmp/input" > "$tmp/actual"
if ! cmp "$tmp/input" "$tmp/actual"; then
  echo 'Rattle cat smoke test changed the input bytes.' >&2
  exit 1
fi
echo 'Rattle cat smoke test passed.'
