module type Namegen = Namegen_intf.Namegen

module MakeGreedyNamegen : Namegen
(** An implementation of [Namegen] that uses a greedy strategy to perform very
    few relabelings per call to [compress ()]. This implementation IS NOT
    {i stable}, in the sense that [compress ()] does not preserve the creation
    order of names.

    Time complexity:
    - [create ()] - {i O(1)} amortized
    - [erase n] - {i O(1)} worst-case
    - [validate n] - {i O(1)} worst-case
    - [get_id n] - {i O(1)} worst-case
    - [bound_id ()] - {i O(1)} worst-case
    - [compress ()] - {i O(1)} average-case amortized *)

module MakeStableNamegen : Namegen
(** An implementation of [Namegen] that reassembles the entire data structure
    per call to [compress ()]. This implementation IS {i stable}, in the sense
    that [compress ()] preserves the creation order of names.

    Time complexity:
    - [create ()] - {i O(1)} worst-case
    - [erase n] - {i O(1)} worst-case
    - [validate n] - {i O(1)} worst-case
    - [get_id n] - {i O(1)} worst-case
    - [bound_id ()] - {i O(1)} worst-case
    - [compress ()] - {i O([bound_id ()])} worst-case *)
