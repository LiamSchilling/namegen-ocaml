open Name_gen
open Traits

module type NameMap = Name_map_intf.NameMap

(** An implementation of [NameMap] that is generic in the interface for keys
    ([Key]) and for values ([Value]).

    After evaluation of [module M = MakeNameMap Key Value], the name generation
    interface [Key] is owned by [M], and should not be used other than by way of
    [M.Key]. [M] is initialized so as to map every already-active key in [Key]
    to the default value exposed by [Value].

    Cost specification, assuming that the provided [Key] interface has
    constant-time [get_id n] and [bound_id ()], and that the provided [Value]
    interface is constant-time:
    - Module initialization - {i O(N)} time worst-case, where {i N} is the
      number of already-active keys in [Key]
    - [Key] - same as provided [Key] interface, except that [create ()] incurs
      an additional {b amortized} {i O(1)} time, and assuming that one call to
      [relabel a r] can be amortized to {i O(1)} time (which is the case for
      both implementations of [NameGen] exposed by [name_gen.mli])
    - [Value] - same as provided [Value] interface
    - [get n] - {i O(1)} time worst-case
    - [set n x] - {i O(1)} time worst-case
    - [remove n] - {i O(1)} time worst-case
    - [contains n] - {i O(1)} time worst-case *)
module MakeNameMap : functor (Key : NameGen) -> functor (Value : Inhabited) ->
  NameMap with module Key = Key and module Value = Value

(** An implementation of [NameMap] that is generic in the interface for keys
    ([Key]) and for values ([Value]), and which safely handles values that may
    refer to other keys. This model easily specializes to the following data
    structures, which are developed in [graphs.mli]:
    - Adjacency-list graphs - keys are nodes and values are collections of nodes
    - Deterministic automata - keys are states and values are character-to-state
      maps

    After evaluation of [module M = MakeNameMap Key Value], the name generation
    interface [Key] is owned by [M], and should not be used other than by way of
    [M.Key]. [M] is initialized so as to map every already-active key in [Key]
    to the empty value exposed by [Value].

    Cost specification:
    - refer to the implementation; analysis will depend on the provided [Value]
      interface; see [graphs.mli] for special cases *)
module MakeNameToNameMap : functor
  (Key : NameGen)
  -> functor
  (Value : Filterable with type elem = Key.t)
  ->
  NameMap with module Key = Key and module Value = InhabitedOfFilterable(Value)
