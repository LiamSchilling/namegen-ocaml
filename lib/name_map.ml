open Name_gen
open Traits

module type NameMap = Name_map_intf.NameMap

module MakeNameMap (Key : NameGen) (Value : Inhabited) = struct
  let store = Dynarray.init (Key.bound_id ()) (fun _ -> Value.default ())

  module Key = struct
    include Key

    let create () =
      Dynarray.add_last store (Value.default ());
      Key.create ()

    let erase n =
      Dynarray.set store (Key.get_id n) (Value.default ());
      Key.erase n

    let compress () =
      let r = Key.compress () in
      Key.relabel
        ~move:(fun ~into:i ~from:j ->
          Dynarray.set store i (Dynarray.get store j))
        r;
      Dynarray.truncate store (Key.bound_id ());
      r
  end

  module Value = Value

  let get n = Dynarray.get store (Key.get_id n)
  let set n x = Dynarray.set store (Key.get_id n) x
  let remove n = set n (Value.default ())
  let contains n = Value.is_default (get n)
end

module MakeNameToNameMap
    (Key_ : NameGen)
    (Value_ : Filterable with type elem = Key_.t) =
struct
  include MakeNameMap (Key_) (InhabitedOfFilterable (Value_))

  let get n =
    let x = Value_.filter Key_.is_valid (get n) in
    set n x;
    x

  let contains n = Value_.is_empty (get n)
end
