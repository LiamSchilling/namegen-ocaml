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

module type Table = sig
  type key
  type value
  type t

  val find : t -> key -> value option
  val insert : t -> key -> value -> unit
  val remove : t -> key -> unit
end
