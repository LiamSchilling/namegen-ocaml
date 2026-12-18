open Name_gen
open Name_map
open Traits

module type Graph = Graphs_intf.Graph
module type SuccessorGraph = Graphs_intf.SuccessorGraph
module type MultiGraph = Graphs_intf.MultiGraph
module type Automaton = Graphs_intf.Automaton
module type DeciderAutomaton = Graphs_intf.DeciderAutomaton
module type SubsequentialTransducer = Graphs_intf.SubsequentialTransducer

module MakeGraph (Map : NameMap) = struct
  module Node = Map.Key

  type adjacency = Map.Value.t

  let get_adj s = Map.get s
  let set_adj s x = Map.set s x
end

module MakeSuccessorGraph (Node : NameGen) =
  MakeGraph
    (MakeNameToNameMap
       (Node)
       (OptionFilterable (struct
         type t = Node.t
       end)))

module MakeMultiGraph (Node : NameGen) =
  MakeGraph
    (MakeNameToNameMap
       (Node)
       (ListFilterable (struct
         type t = Node.t
       end)))

module MakeAutomaton (Map : NameMap) (Tr : Table) (Init : Inhabited) = struct
  include MakeGraph (Map)

  let init = ref (Init.default ())

  type char = Tr.key
  type edge = Tr.value

  module Tr = Tr

  type initial = Init.t

  let get_init () = !init
  let set_init x = init := x
end
