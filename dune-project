(lang dune 3.25)

(name namegen)

(version 0.3.0)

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
  "This package provides multiple implementations of an interface for generation of globally unique names associated with small integer identifiers. Applications include abstract binding syntax, node/state generation for unbounded graph/state models, and dense representations of name-indexed maps. Memory management mechanisms are exposed to the user, allowing one to erase names that are no longer in use, and to take advantage of the freed up identifiers by way of relabeling strategies that compress the identifier space.")
 (depends
  (ocaml (>= 5.2))
  (ocamlformat (and (= 0.30.0) :with-dev-setup)))
 (tags
  ("name generation"
   "stable identifiers"
   "graphs"
   "automata")))
