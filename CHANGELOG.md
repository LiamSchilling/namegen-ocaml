# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2024-12-16

### Added
- `Namegen` interface exposing name creation and erasure, safe detection of erased names, retrieval of bounded integer identifiers, and compression of the identifier space returning a sparse map of the changes.
- Formal specification of `Namegen` in the Gospel language.
- The "greedy" implementation of `Namegen`, which delays erasures until the time of compression, and at that point swaps erased identifiers with names of greatest identifier in order to perform very few relabelings.
- The "stable" implementation of `Namegen`, which reassembles the entire data structure, in creation order, on every compression.

[0.1.0]: https://github.com/LiamSchilling/namegen-ocaml/tree/0.1.0
