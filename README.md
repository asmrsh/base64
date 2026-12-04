# base64

RFC 4648 Base64 encoding and decoding with caller-owned buffers. Linux x86-64 SysV static library for ASMR from [upstream Rust source](https://github.com/marshallpierce/rust-base64/tree/0695a61d83f568f4892ac3036001925a9b5c375b) (0.23.1).

The standard alphabet and canonical padding are supported. See the header for error codes and buffer constraints. C declarations are in [`include/base64/base64.h`](include/base64/base64.h). In GNU assembly, include `base64/api.inc`.

## Build and verify

```sh
asmr sync
asmr build --release
./tools/check.sh
```

The build consumes the checked-in assembly. The check script uses ASFF 0.6.3 or later and compares every exported entry against the pinned Rust dependency in [Cargo.lock](Cargo.lock). Use `ASMR` and `ASFF` to select local executables.

Run `./tools/export.sh` to regenerate [`src/base64.s`](src/base64.s) from [`reference/lib.rs`](reference/lib.rs). The baseline uses rustc 1.100.0, LLVM 23.1.5, opt-level 3, fat LTO and the generic x86-64 target. Original compiler output goes to `.work/llvm/`.

## Release

`./tools/release.py` checks a cold package import and a libc-free link and run. Add `--registry-checkout /path/to/asmr-index` to run the official offline verifier and `--out .work/release` to write the release asset and index entry. The declared repository is `asmrsh/base64`, and each release uses its own version tag.

## License

The project adaptation and tooling are [MIT-licensed](LICENSE), copyright 2026 LIghtJUNction. Upstream and transitive license notices are in [`licenses/`](licenses/).
