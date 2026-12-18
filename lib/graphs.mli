open Name_gen
open Name_map
open Traits

type 'b automaton_adjacency = 'b Graphs_intf.automaton_adjacency
type ('a, 'b) transducer_edge = ('a, 'b) Graphs_intf.transducer_edge
type ('a, 'b) transducer_adjacency = ('a, 'b) Graphs_intf.transducer_adjacency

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
  (Init : Inhabited with type t = Tr.value)
  ->
  Automaton
    with module Node = Map.Key
     and type char = Tr.key
     and type edge = Tr.value
     and module Tr = Tr
     and type adjacency = Map.Value.t

module MakeDeciderAutomaton : functor
  (Node : NameGen)
  -> functor
  (Tr : Table with type value = Node.t)
  -> functor
  (Filter : Filterable with type elem = Node.t and type t = Tr.t)
  -> (Init : Inhabited with type t = Node.t)
  ->
  DeciderAutomaton
    with module Node = Node
     and type char = Tr.key
     and module Tr = Tr

module MakeSubsequentialTransducer : functor
  (Node : NameGen)
  -> functor
  (Str : sig
     type t
   end)
  -> functor
  (Tr : Table with type value = (Str.t, Node.t) transducer_edge)
  -> functor
  (Filter : Filterable with type elem = Node.t and type t = Tr.t)
  -> (Init : Inhabited with type t = (Str.t, Node.t) transducer_edge)
  ->
  SubsequentialTransducer
    with module Node = Node
     and type char = Tr.key
     and type string = Str.t
     and module Tr = Tr
