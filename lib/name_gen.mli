type dynarray_intf = Name_gen_intf.dynarray_intf

module type NameGen = Name_gen_intf.NameGen

val capture_dynarray : 'a Dynarray.t -> dynarray_intf
(** Wrap a dynamic array into a minimal [dynarray_intf] interface, by way of
    which the array may be mutated in-place. *)

(** An implementation of [NameGen] that uses a greedy strategy to perform very
    few relabelings per call to [compress ()]. This implementation IS NOT
    {i stable}, in the sense that [compress ()] does not preserve the creation
    order of names.

    Cost specification:
    - [create ()] - {i O(1)} time amortized
    - [erase n] - {i O(1)} time worst-case
    - [validate n] - {i O(1)} time worst-case
    - [get_id n] - {i O(1)} time worst-case
    - [bound_id ()] - {i O(1)} time worst-case
    - [equal n m] - {i O(1)} time worst-case
    - [r = compress ()] - {i O(1)} time amortized; the potential {i |}[r]{i |}
      of [r] is defined as the number of successful calls to [erase n] since the
      previous call to [compress ()]
    - [relabel a r] - {i O(|}[r]{i |)} time worst-case, assuming the array
      interface [a] is constant-time; because of the definition of
      {i |}[r]{i |}, a constant number of calls to [relabel a r] may be
      amortized to {i O(1)} time *)
module MakeGreedyNameGen : functor () -> NameGen

(** An implementation of [NameGen] that reassembles the entire data structure
    per call to [compress ()]. This implementation IS {i stable}, in the sense
    that [compress ()] preserves the creation order of names.

    Cost specification:
    - [create ()] - {i O(1)} time worst-case
    - [erase n] - {i O(1)} time worst-case
    - [validate n] - {i O(1)} time worst-case
    - [get_id n] - {i O(1)} time worst-case
    - [bound_id ()] - {i O(1)} time worst-case
    - [equal n m] - {i O(1)} time worst-case
    - [r = compress ()] - {i O(}[bound_id ()]{i )} time worst-case, taking the
      value of [bound_id ()] {b before} the call to [compress ()]; the potential
      {i |}[r]{i |} of [r] is defined as the value of [bound_id ()] {b before}
      the call to [compress ()]
    - [relabel a r] - {i O(|}[r]{i |)} time worst-case, assuming the array
      interface [a] is constant-time; because of the definition of
      {i |}[r]{i |}, a constant number of calls to [relabel a r] may be
      amortized to {i O(1)} time *)
module MakeStableNameGen : functor () -> NameGen
