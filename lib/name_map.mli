open Name_gen
open Traits

module type NameMap = Name_map_intf.NameMap

module MakeNameMap : functor (Key : NameGen) -> functor (Value : Inhabited) ->
  NameMap with module Key = Key and module Value = Value

module MakeNameToNameMap : functor
  (Key : NameGen)
  -> functor
  (Value : Filterable with type elem = Key.t)
  ->
  NameMap with module Key = Key and module Value = InhabitedOfFilterable(Value)
