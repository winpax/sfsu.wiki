I use the Rust MSVC toolchain, as it provides the best compatibility with existing Windows software, gives significantly smaller Windows binaries compared to GNU, and generally requires less setup for another user trying to build from source.

However, unfortunately, the MSVC x86 build tends to get flagged for being a Trojan. I have no idea why. This doesn't happen on GNU builds, it doesn't happen on x64 builds and it is inconsistent between versions.

**I pinky-promise this program is not a Trojan. If you're worried, feel free to [build it yourself](https://github.com/jewlexx/sfsu/wiki/Building) or look at the source code.**

All builds are uploaded and checked by [VirusTotal](https://www.virustotal.com/), where you can check the analysis of the [32-bit](https://www.virustotal.com/gui/file/33db5262296be31a9094181eff60790e2ec4ce8f66dc9720f5c17b3f8e2df950?nocache=1) and [64-bit](https://www.virustotal.com/gui/file/10238ada6372f3b8341f98be326e1e0e1413ce527f0da9c17445483cb243a93a?nocache=1) executables for [v1.4.10](https://github.com/jewlexx/sfsu/releases/tag/v1.4.10) yourself.