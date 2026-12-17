module type Filterable = Traits_intf.Filterable
module type Inhabited = Traits_intf.Inhabited

module OptionFilterable : functor
  (Elem : sig
     type t
   end)
  -> Filterable with type elem = Elem.t and type t = Elem.t option

module ListFilterable : functor
  (Elem : sig
     type t
   end)
  -> Filterable with type elem = Elem.t and type t = Elem.t list

module InhabitedOfFilterable : functor (Filter : Filterable) ->
  Inhabited with type t = Filter.t
