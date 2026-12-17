open Name_gen
open Traits

module type Graph = sig
  module State : NameGen

  type adj

  val get_adj : State.t -> adj
  val set_adj : State.t -> adj -> unit
end

module type SuccessorGraph = sig
  module State : NameGen

  type adj = State.t option

  include Graph with module State := State and type adj := adj
end

module type MultiGraph = sig
  module State : NameGen

  type adj = State.t list

  include Graph with module State := State and type adj := adj
end
