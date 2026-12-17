open Name_gen
open Traits

module type NameMap = sig
  module Key : NameGen
  module Value : Inhabited

  val get : Key.t -> Value.t
  val set : Key.t -> Value.t -> unit
  val remove : Key.t -> unit
  val contains : Key.t -> bool
end
