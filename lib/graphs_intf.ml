open Name_gen
open Traits

type 'b automaton_adjacency = { is_final : bool; transitions : 'b }
(** [table automaton_adjacency] is the type of adjacency data associated with
    each state of a decider automaton, if [table] if the type of
    character-to-state maps.
    - [is_final] marks whether the state is a final/accepting state.
    - [transitions] is a map of characters to their destination states. *)

type ('a, 'b) transducer_edge = { output : 'a; destination : 'b }
(** [(string , node) transducer_edge] is the type of edges/transitions in a
    subsequential transducer, if [string] is the type of output strings and
    [node] is the type of transducer states.
    - [output] is the output string along the edge.
    - [destination] is the destination state of the edge. *)

type ('a, 'b) transducer_adjacency = {
  final_output : 'a option;
  transitions : 'b;
}
(** [(string, table) transducer_adjacency] is the type of adjacency data
    associated with each state of a subsequential transducer, if [string] is the
    type of output strings and [node] is the type of transducer states.
    - [final_output] is the final output string of the state, of [None] if the
      state is not a final/accepting state.
    - [transitions] is a map of input characters to their outgoing edges. *)

module type Graph = sig
  module Node : NameGen

  type adjacency

  val get_adj : Node.t -> adjacency
  val set_adj : Node.t -> adjacency -> unit
end

module type SuccessorGraph = sig
  module Node : NameGen

  type adjacency = Node.t option

  include Graph with module Node := Node and type adjacency := adjacency
end

module type MultiGraph = sig
  module Node : NameGen

  type adjacency = Node.t list

  include Graph with module Node := Node and type adjacency := adjacency
end

module type Automaton = sig
  module Node : NameGen

  type char
  type edge

  module Tr : Table with type key = char and type value = edge

  type adjacency

  val get_init : unit -> edge
  val set_init : edge -> unit

  include Graph with module Node := Node and type adjacency := adjacency
end

module type DeciderAutomaton = sig
  module Node : NameGen

  type char
  type edge = Node.t

  module Tr : Table with type key = char and type value = edge

  type adjacency = Tr.t automaton_adjacency

  include
    Automaton
      with module Node := Node
       and type char := char
       and type edge := edge
       and module Tr := Tr
       and type adjacency := adjacency
end

module type SubsequentialTransducer = sig
  module Node : NameGen

  type char
  type string
  type edge = (string, Node.t) transducer_edge

  module Tr : Table with type key = char and type value = edge

  type adjacency = (string, Tr.t) transducer_adjacency

  include
    Automaton
      with module Node := Node
       and type char := char
       and type edge := edge
       and module Tr := Tr
       and type adjacency := adjacency
end
