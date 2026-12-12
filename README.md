# byteorder

<!-- readmeter:views -->
![README](https://github.com/LIghtJUNction/gh-readmeter/releases/download/portfolio-readmeters/repo-1483952019.gif)![README views (estimated)](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapi.github.com%2Frepos%2FLIghtJUNction%2Fgh-readmeter%2Freleases%2Fassets%2F872186766&query=%24.download_count&label=README%20%E6%9F%A5%E7%9C%8B%E6%AC%A1%E6%95%B0%EF%BC%88%E4%BC%B0%E7%AE%97%EF%BC%89&style=flat-square&labelColor=24292f&color=087f70)
<!-- /readmeter:views -->

Unaligned 16-, 32- and 64-bit reads and writes in either byte order. Linux x86-64 SysV static library for ASMR from [upstream Rust source](https://github.com/BurntSushi/byteorder/tree/26fab7072f690578170fec7dc1563d8a7b0e15a6) (1.5.1).

Each pointer must cover the width of the integer in accessible bytes. C declarations are in [`include/byteorder/byteorder.h`](include/byteorder/byteorder.h). In GNU assembly, include `byteorder/api.inc`.

### Public API

The installed GAS header contains register contracts and the installed C header supports C and C++. Status or size constants are declared in both headers where applicable. After the sparse index is published, inspect contracts with `asmr reuse api byteorder::byteorder_read_be32` or import individual exports with `asmr reuse add byteorder::byteorder_read_be32`.

## Build and verify

```sh
asmr sync
asmr build --release
./tools/check.sh
```

The build consumes the checked-in assembly. The check script uses ASFF 0.6.3 or later and compares every exported entry against the pinned Rust dependency in [Cargo.lock](Cargo.lock). Use `ASMR` and `ASFF` to select local executables.

Run `./tools/export.sh` to regenerate [`src/byteorder.s`](src/byteorder.s) from [`reference/lib.rs`](reference/lib.rs). The baseline uses rustc 1.100.0, LLVM 23.1.5, opt-level 3, fat LTO and the generic x86-64 target. Export uses [gas-macro](https://github.com/asmrsh/gas-macros) to factor repeated ELF and unwind directives. Select the CLI with `GAS_MACRO`. Raw compiler assembly is saved as `.work/llvm/*.s.raw`. Run `asmr api src` to inspect the public register contracts.

## Release

`./tools/release.py` checks a cold package import and a libc-free link and run. Add `--registry-checkout /path/to/asmr-index` to run the official offline verifier and `--out .work/release` to write the release asset and index entry. The declared repository is `asmrsh/byteorder`, and each release uses its own version tag.

Use the ASMR publisher to prepare sparse exports from this checkout. Use the repository tag in the release URL and upload the generated assets before publishing their index records.

```sh
python3 /path/to/asmr/scripts/publish-reuse.py --compress --bundle --out .work/reuse \
  --url 'https://github.com/asmrsh/{package}/releases/download/v{version}/{asset}' .
```

## License

The project adaptation and tooling are [MIT-licensed](LICENSE), copyright 2026 LIghtJUNction. Upstream and transitive license notices are in [`licenses/`](licenses/).
