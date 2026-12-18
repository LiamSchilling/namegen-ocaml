(** A type equipped with a distinguished [default ()] member. *)
module type Inhabited = sig
  type t
  (** The target type. *)

  val default : unit -> t
  (** A distinguished default member. *)

  val is_default : t -> bool
  (** Check that a member is the default member. *)
end

(** A type—which is taken to denote a collection of [elem] values—equipped with
    a distinguished [empty ()] member and a [filter] method. *)
module type Filterable = sig
  type elem
  (** The type of elements in a collection. *)

  type t
  (** The target collection type. *)

  val empty : unit -> t
  (** A distinguished empty collection. *)

  val is_empty : t -> bool
  (** Check that a collection is the empty collection. *)

  val filter : (elem -> bool) -> t -> t
  (** Filter a collection so that only elements satisfying the predicate remain.
  *)
end

(** An interface for mutable key-value maps (called "tables"), with the ability
    to retrieve the value associated with a key (if it exists), to set the value
    of a key, and to remove a key. *)
module type Table = sig
  type key
  (** The type of keys. *)

  type value
  (** The type of values. *)

  type t
  (** The type of "tables", or key-value maps. *)

  val find : t -> key -> value option
  (** Retrieve the value associated with a key, or return [None] if the key is
      not present in the table. *)

  val insert : t -> key -> value -> unit
  (** Set the value associated with a key. The previous value is discarded. *)

  val remove : t -> key -> unit
  (** Remove a key and its associated value, or do nothing if the key is not
      present in the table. *)

  val contains : t -> key -> bool
  (** Check whether the table contains a key. *)
end
