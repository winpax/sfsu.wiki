# Building yourself

> ⚠️ Instructions are only for Windows for now

## Windows

### Prerequisites

- [Rustup](https://rustup.rs/)
- [Rust](https://www.rust-lang.org/) toolchain matching the one referenced in [rust-toolchain.toml](rust-toolchain.toml) (should be automatically installed)
- [Visual Studio](https://visualstudio.microsoft.com/) - Set up as Rustup recommends
- [Just](https://github.com/casey/just) - Optional, used for generating releases, but not required expressly for builds
- [PowerShell v7](https://github.com/PowerShell/PowerShell) - Optional, used by Scoop itself

### Building

> You may need to restart your shell in order for the Rust toolchain to appear in your PATH

Building at this point is as simple as running `cargo build` in the root folder of the project. Cargo will handle the rest. This may take a while the first time, don't worry, Rust builds are [notoriously slow](https://prev.rust-lang.org/en-US/faq.html#why-is-rustc-slow)
