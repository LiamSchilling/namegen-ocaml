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

module MakeDeciderAutomaton
    (Node : NameGen)
    (Tr : Table with type value = Node.t)
    (Filter : Filterable with type elem = Node.t and type t = Tr.t)
    (Init : Inhabited with type t = Node.t) =
  MakeAutomaton
    (MakeNameToNameMap
       (Node)
       (struct
         type elem = Node.t
         type t = Tr.t automaton_adjacency

         let empty () : t = { is_final = false; transitions = Filter.empty () }

         let is_empty (x : t) =
           (not x.is_final) && Filter.is_empty x.transitions

         let filter p (x : t) : t =
           { x with transitions = Filter.filter p x.transitions }
       end))
       (Tr)
    (Init)

module MakeSubsequentialTransducer
    (Node : NameGen)
    (Str : sig
      type t
    end)
    (Tr : Table with type value = (Str.t, Node.t) transducer_edge)
    (Filter : Filterable with type elem = Node.t and type t = Tr.t)
    (Init : Inhabited with type t = (Str.t, Node.t) transducer_edge) =
struct
  type string = Str.t

  include
    MakeAutomaton
      (MakeNameToNameMap
         (Node)
         (struct
           type elem = Node.t
           type t = (Str.t, Tr.t) transducer_adjacency

           let empty () : t =
             { final_output = None; transitions = Filter.empty () }

           let is_empty (x : t) =
             Option.is_none x.final_output && Filter.is_empty x.transitions

           let filter p (x : t) : t =
             { x with transitions = Filter.filter p x.transitions }
         end))
         (Tr)
      (Init)
end
