# Build and test Rattle

## Full bootstrap

Use an x86-64 Linux host with AVX2, Bash 4.4 or newer, GNU coreutils, GCC, Git, [rustup](https://rustup.rs/), and network access. Install [Bazelisk](https://github.com/bazelbuild/bazelisk) as `bazel` to run Rattle programs and tests. Bazelisk reads the repository's [Bazel pin](../rattle/.bazelversion).

Upstream reports four to six hours for the bootstrap on 12 cores with 32 GiB of RAM. Its full Bazel test suite needs about 100 GB of disk. [Upstream build and test instructions](../rattle/README.md#building-from-source)

Run from a clean checkout of the commit you want to build:

```sh
scripts/bootstrap-linux.sh
scripts/smoke-rattle.sh
```

The wrapper prints the source commit, host, Rust and GCC versions, and hashes of the AnTT toolchain and dependency lock files. The upstream bootstrap builds from source and compares its last two self-hosted compiler stages byte for byte. It writes the compiler to `rattle/build/rattle` and prints its SHA-256. Keep the build log and compare the final SHA-256 from a second clean checkout to check reproducibility across independent builds.

## Fast CI checks

The hosted job runs the existing positive and negative AnTT fixture suite and checks an example from the primer with its cache disabled. Run the same commands locally:

```sh
cd antt
cargo test --locked -p antt --test fixture_gate
cargo run --locked -p antt -- check --no-cache docs/primer/src/Snippets.antt
```

The hosted job covers AnTT. Run the full Rattle bootstrap and Bazel suite separately on a suitably sized x86-64 Linux host.

## Upstream provenance

This fork starts from [Anthropic commit `3237c149`](https://github.com/anthropics/rattle/commit/3237c1496bb7566637d2bacf51c67d8c984d4e56). The original license and attribution are in [LICENSE](../LICENSE) and [NOTICE](../NOTICE).
