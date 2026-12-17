module type Inhabited = sig
  type t

  val default : unit -> t
  val is_default : t -> bool
end

module type Filterable = sig
  type elem
  type t

  val empty : unit -> t
  val is_empty : t -> bool
  val filter : (elem -> bool) -> t -> t
end
