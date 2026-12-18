# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.3.0]

## [0.2.0] - 2024-12-16

### Added
- Equality testing to the `Namegen` interface.
- Internalize relabaling destroyed data to the `Namegen` interface. Compression now returns a value of an abstract `relabeling` type, which can be passed to a new `relabel` method to recover the data in-place using an implementation-specific strategy.
- Skeleton README.

### Removed
- Gospel specification. Unfortunately, the language is not sufficiently expressive to describe the control structure of the interface.

## [0.1.0] - 2024-12-16

### Added
- `Namegen` interface exposing name creation and erasure, safe detection of erased names, retrieval of bounded integer identifiers, and compression of the identifier space returning a sparse map of the changes.
- Formal specification of `Namegen` in the Gospel language.
- The "greedy" implementation of `Namegen`, which delays erasures until the time of compression, and at that point swaps erased identifiers with names of greatest identifier in order to perform very few relabelings.
- The "stable" implementation of `Namegen`, which reassembles the entire data structure, in creation order, on every compression.

[0.2.0]: https://github.com/LiamSchilling/namegen-ocaml/compare/0.2.0...0.3.0
[0.2.0]: https://github.com/LiamSchilling/namegen-ocaml/compare/0.1.0...0.2.0
[0.1.0]: https://github.com/LiamSchilling/namegen-ocaml/tree/0.1.0
