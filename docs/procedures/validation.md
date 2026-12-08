# Validation

Run in the Bonk repository before opening a pull request. The checks every pull request must pass are listed in Bonk's [CONTRIBUTING.md](https://github.com/FantasmaGlad/Bonk/blob/main/docs/CONTRIBUTING.md); CI runs them and the checks below.

Release build:

```bash
cargo build --workspace --release --locked
```

Cross lint, as the Linux job of ci.yml runs it. Nothing is linked, so ring's C code is never compiled, and true stands in for each C compiler and archiver:

```bash
export CC_x86_64_pc_windows_gnu=true
export AR_x86_64_pc_windows_gnu=true
export CC_i686_pc_windows_gnu=true
export AR_i686_pc_windows_gnu=true
export CC_x86_64_apple_darwin=true
export AR_x86_64_apple_darwin=true
export CC_aarch64_linux_android=true
export AR_aarch64_linux_android=true
export CC_riscv64gc_unknown_linux_gnu=true
export AR_riscv64gc_unknown_linux_gnu=true
rustup target add x86_64-pc-windows-gnu \
  i686-pc-windows-gnu x86_64-apple-darwin \
  aarch64-linux-android riscv64gc-unknown-linux-gnu
for target in x86_64-pc-windows-gnu \
  i686-pc-windows-gnu x86_64-apple-darwin \
  riscv64gc-unknown-linux-gnu; do
  cargo clippy --workspace --all-targets --locked \
    --target "$target" -- -D warnings
done
cargo clippy -p bonk-core -p bonk-ops -p bonk-cli \
  -p bonk-android -p bonk-ui --all-targets --locked \
  --target aarch64-linux-android -- -D warnings
```

Workflows: actionlint and zizmor on .github, no finding.

Boot code: after a change under crates/bonk-core/src/boot, run crates/bonk-core/boot/assemble.sh and check that git diff shows nothing; the BIOS boot workflow must pass.

Tests never open a real disk and never depend on the clock.
