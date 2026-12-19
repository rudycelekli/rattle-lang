#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ "$(uname -s)" != Linux || "$(uname -m)" != x86_64 ]]; then
  echo 'Rattle bootstrap requires x86-64 Linux.' >&2
  exit 1
fi
if ! grep -qw avx2 /proc/cpuinfo; then
  echo 'Rattle bootstrap requires AVX2.' >&2
  exit 1
fi
for tool in rustup gcc git sha256sum; do
  if ! command -v "$tool" >/dev/null; then
    printf 'Required tool missing: %s\n' "$tool" >&2
    exit 1
  fi
done

printf 'Source commit: %s\n' "$(git -C "$root" rev-parse HEAD)"
printf 'Host: %s\n' "$(uname -smr)"
if [[ -n "$(git -C "$root" status --porcelain --untracked-files=normal)" ]]; then
  echo 'This checkout has local changes. Record them alongside the source commit.' >&2
fi
toolchain="$(sed -nE 's/^channel[[:space:]]*=[[:space:]]*"([^"]+)".*/\1/p' "$root/antt/rust-toolchain.toml")"
if [[ -z "$toolchain" ]]; then
  echo 'Could not read the Rust toolchain pin from antt/rust-toolchain.toml.' >&2
  exit 1
fi
rustup toolchain install "$toolchain" --profile minimal
rustup target add --toolchain "$toolchain" x86_64-unknown-linux-musl
rustup run "$toolchain" rustc --version --verbose
rustup run "$toolchain" cargo --version
(
  cd "$root/antt"
  sha256sum Cargo.lock rust-toolchain.toml
)
cd "$root/rattle"
gcc --version | sed -n '1p'
exec rustup run "$toolchain" ./bootstrap.sh
