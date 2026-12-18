open Name_gen
open Traits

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

  type initial
  type adjacency

  val get_init : unit -> initial
  val set_init : initial -> unit

  include Graph with module Node := Node and type adjacency := adjacency
end

module type DeciderAutomaton = sig
  module Node : NameGen

  type char
  type edge = Node.t

  module Tr : Table with type key = char and type value = edge

  type initial = Node.t
  type adjacency = { is_final : bool; transitions : Tr.t }

  include
    Automaton
      with module Node := Node
       and type char := char
       and type edge := edge
       and module Tr := Tr
       and type initial := initial
       and type adjacency := adjacency
end

module type SubsequentialTransducer = sig
  module Node : NameGen

  type char
  type string
  type edge = { output : string; destination : Node.t }

  module Tr : Table with type key = char and type value = edge

  type initial = { output : string; node : Node.t }
  type adjacency = { final_output : string option; transitions : Tr.t }

  include
    Automaton
      with module Node := Node
       and type char := char
       and type edge := edge
       and module Tr := Tr
       and type initial := initial
       and type adjacency := adjacency
end
