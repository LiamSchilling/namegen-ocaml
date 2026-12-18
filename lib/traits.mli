module type Inhabited = Traits_intf.Inhabited
module type Filterable = Traits_intf.Filterable
module type Table = Traits_intf.Table

(** An instance of [Filterable] for the ['a option] type. *)
module OptionFilterable : functor
  (Elem : sig
     type t
   end)
  -> Filterable with type elem = Elem.t and type t = Elem.t option

(** An instance of [Filterable] for the ['a list] type. *)
module ListFilterable : functor
  (Elem : sig
     type t
   end)
  -> Filterable with type elem = Elem.t and type t = Elem.t list

(** Every instance of [Filterable] induces a canonical instance of [Inhabited].
*)
module InhabitedOfFilterable : functor (Filter : Filterable) ->
  Inhabited with type t = Filter.t
