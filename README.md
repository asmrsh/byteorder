# byteorder

Unaligned 16-, 32- and 64-bit reads and writes in either byte order. Linux x86-64 SysV static library for ASMR from [upstream Rust source](https://github.com/BurntSushi/byteorder/tree/26fab7072f690578170fec7dc1563d8a7b0e15a6) (1.5.1).

Each pointer must cover the width of the integer in accessible bytes. C declarations are in [`include/byteorder/byteorder.h`](include/byteorder/byteorder.h). In GNU assembly, include `byteorder/api.inc`.

## Build and verify

```sh
asmr sync
asmr build --release
./tools/check.sh
```

The build consumes the checked-in assembly. The check script uses ASFF 0.6.3 or later and compares every exported entry against the pinned Rust dependency in [Cargo.lock](Cargo.lock). Use `ASMR` and `ASFF` to select local executables.

Run `./tools/export.sh` to regenerate [`src/byteorder.s`](src/byteorder.s) from [`reference/lib.rs`](reference/lib.rs). The baseline uses rustc 1.100.0, LLVM 23.1.5, opt-level 3, fat LTO and the generic x86-64 target. Original compiler output goes to `.work/llvm/`.

## Release

`./tools/release.py` checks a cold package import and a libc-free link and run. Add `--registry-checkout /path/to/asmr-index` to run the official offline verifier and `--out .work/release` to write the release asset and index entry. The declared repository is `asmrsh/byteorder`, and each release uses its own version tag.

## License

The project adaptation and tooling are [MIT-licensed](LICENSE), copyright 2026 LIghtJUNction. Upstream and transitive license notices are in [`licenses/`](licenses/).
