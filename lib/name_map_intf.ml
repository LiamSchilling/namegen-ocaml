open Name_gen
open Traits

(** A mutable key-value map interface with an unbounded space of keys, given by
    a name generator ([NameGen]). The values are equipped with a default member
    (exposed by the [Inhabited] trait), which is taken to mean that the
    corresponding key is not present in the map. A newly-generated key initially
    maps to the default value. *)
module type NameMap = sig
  module Key : NameGen
  (** The interface for keys and key generation. *)

  module Value : Inhabited
  (** The interface for values. *)

  val get : Key.t -> Value.t
  (** Retrieve the value associated with a key. If the resulting value is the
      default value, then it is taken to be that the key is not present in the
      map. *)

  val set : Key.t -> Value.t -> unit
  (** Set the value associated with a key. This can have the effect of removing
      the key from the map, if the chosen value is the default value. *)

  val remove : Key.t -> unit
  (** Effectively remove a key from the map by setting its associated value to
      the default value. *)

  val contains : Key.t -> bool
  (** Check whether the map contains a key by checking if its associated value
      is the default value. *)
end
