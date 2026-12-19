# Quickstart

Rattle is a systems programming language with contracts. A `requires` clause describes what a caller must establish. An `ensures` clause describes what the function promises to return or establish. AnTT is the language used to write those contracts and proofs.

Clone the independent source tree:

```sh
git clone https://github.com/rudycelekli/rattle-lang.git
cd rattle-lang
```

## Check an AnTT proof

From the repository root, with [rustup](https://rustup.rs/) and a C compiler installed:

```sh
cd antt
cargo run --locked -p antt -- check --no-cache docs/primer/src/Snippets.antt
cd ..
```

Cargo builds with the nightly pinned in [rust-toolchain.toml](../antt/rust-toolchain.toml). The checker should exit successfully. This checks the proof assistant and exercises the same command as CI. The first Cargo build is the slowest.

[Read the proof primer](../antt/docs/primer.md) or [open the example source](../antt/docs/primer/src/Snippets.antt).

## Build and run a Rattle program

On **x86-64 Linux with AVX2**, follow the [build prerequisites](build.md), then run:

```sh
scripts/bootstrap-linux.sh
scripts/smoke-rattle.sh
```

The bootstrap takes several hours. The smoke test builds and runs Rattle's `cat` example, sends two lines on standard input, and checks that its output matches byte for byte. It should print `Rattle cat smoke test passed.`

[Read the Rattle language guide](../rattle/docs/guide.md) or [open the example source](../rattle/tests/programs/cat/src/main.rt).
