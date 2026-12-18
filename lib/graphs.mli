open Name_gen
open Name_map
open Traits

module type Graph = Graphs_intf.Graph
module type SuccessorGraph = Graphs_intf.SuccessorGraph
module type MultiGraph = Graphs_intf.MultiGraph
module type Automaton = Graphs_intf.Automaton
module type DeciderAutomaton = Graphs_intf.DeciderAutomaton
module type SubsequentialTransducer = Graphs_intf.SubsequentialTransducer

module MakeGraph : functor (Map : NameMap) ->
  Graph with module Node = Map.Key and type adjacency = Map.Value.t

module MakeSuccessorGraph : functor (Node : NameGen) ->
  SuccessorGraph with module Node = Node

module MakeMultiGraph : functor (Node : NameGen) ->
  MultiGraph with module Node = Node

module MakeAutomaton : functor
  (Map : NameMap)
  -> functor
  (Tr : Table)
  -> functor
  (Initial : Inhabited)
  ->
  Automaton
    with module Node = Map.Key
     and type char = Tr.key
     and type edge = Tr.value
     and module Tr = Tr
     and type initial = Initial.t
     and type adjacency = Map.Value.t
