(lang dune 3.25)

(name namegen)

(version 0.1.0)

(generate_opam_files true)

(source
 (github LiamSchilling/namegen-ocaml))

(authors "William (Liam) Schilling")

(maintainers "William (Liam) Schilling")

(license MIT)

(documentation https://liamschilling.github.io/namegen-ocaml/)

(package
 (name namegen)
 (synopsis "Generation of globally unique names and identifiers")
 (description
  "This package provides multiple implementations of an interface for generation of globally unique names associated with small integer identifiers. This is ideal for the common application of map data structures keyed by names, and especially for dense representations. Memory management mechanisms are exposed to the user, allowing one to erase names that are no longer in use, and to take advantage of the resulting free identifiers by way of various relabeling strategies to compress the identifier space. A formal specification of the interface is written in the Gospel specification language.")
 (depends
  (ocaml (>= 5.3.0))
  (gospel (>= 0.3.1))
  (ocamlformat (and (= 0.30.0) :with-dev-setup)))
 (tags
  ("name generation"
   "stable identifiers")))
