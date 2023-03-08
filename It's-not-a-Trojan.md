I use the Rust MSVC toolchain, as it provides the best compatibility with existing Windows software, gives significantly smaller Windows binaries compared to GNU, and generally requires less setup for another user trying to build from source.

However, unfortunately, the MSVC x86 build tends to get flagged for being a Trojan. I have no idea why. This doesn't happen on GNU builds, it doesn't happen on x64 builds and it is inconsistent between versions.

**I pinky-promise this program is not a Trojan. In fact, you can check for yourself anytime [right here](https://github.com/jewlexx/sfsu)**

All builds are uploaded and checked by [VirusTotal](https://www.virustotal.com/).