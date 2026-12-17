open Name_gen
open Name_map

module type Graph = Graphs_intf.Graph
module type SuccessorGraph = Graphs_intf.SuccessorGraph
module type MultiGraph = Graphs_intf.MultiGraph

module GraphOfNameMap : functor (Map : NameMap) ->
  Graph with module State = Map.Key and type adj = Map.Value.t

module MakeSuccessorGraph : functor (State : NameGen) ->
  SuccessorGraph with module State = State

module MakeMultiGraph : functor (State : NameGen) ->
  MultiGraph with module State = State
