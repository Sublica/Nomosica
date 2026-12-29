#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
cargo fmt --all -- --check
cargo clippy --locked --workspace --all-targets --all-features -- -D warnings
cargo clippy --locked --workspace --lib --bins --all-features -- -D warnings -D clippy::unwrap_used -D clippy::expect_used -D clippy::panic -D clippy::panic_in_result_fn -D clippy::let_underscore_must_use
cargo test --workspace --locked
cargo build --locked --release --bin nomosica
binary="${CARGO_TARGET_DIR:-target}/release/nomosica"
case "$binary" in
  /*) ;;
  *) binary="$PWD/$binary" ;;
esac
NOMOSICA_TEST_BIN="$binary" go -C sdk/go test -count=1 -v ./...
