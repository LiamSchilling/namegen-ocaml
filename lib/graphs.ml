open Name_gen
open Name_map
open Traits

module type Graph = Graphs_intf.Graph
module type SuccessorGraph = Graphs_intf.SuccessorGraph
module type MultiGraph = Graphs_intf.MultiGraph

module GraphOfNameMap (Map : NameMap) = struct
  module State = Map.Key

  type adj = Map.Value.t

  let get_adj s = Map.get s
  let set_adj s x = Map.set s x
end

module MakeSuccessorGraph (State : NameGen) =
  GraphOfNameMap
    (MakeNameToNameMap
       (State)
       (OptionFilterable (struct
         type t = State.t
       end)))

module MakeMultiGraph (State : NameGen) =
  GraphOfNameMap
    (MakeNameToNameMap
       (State)
       (ListFilterable (struct
         type t = State.t
       end)))
