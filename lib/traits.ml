module type Inhabited = Traits_intf.Inhabited
module type Filterable = Traits_intf.Filterable
module type Table = Traits_intf.Table

module OptionFilterable (Elem : sig
  type t
end) =
struct
  type elem = Elem.t
  type t = Elem.t option

  let empty () = None
  let is_empty x = Option.is_none x
  let filter p x = Option.bind x (fun y -> if p y then Some y else None)
end

module ListFilterable (Elem : sig
  type t
end) =
struct
  type elem = Elem.t
  type t = Elem.t list

  let empty () = []
  let is_empty x = List.is_empty x
  let filter p x = List.filter p x
end

module InhabitedOfFilterable (Filter : Filterable) = struct
  type t = Filter.t

  let default () = Filter.empty ()
  let is_default x = Filter.is_empty x
end
