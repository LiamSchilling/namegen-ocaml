type dynarray_intf = Name_gen_intf.dynarray_intf

module type NameGen = Name_gen_intf.NameGen

let queue_transfered q =
  let q' = Queue.create () in
  Queue.transfer q q';
  q'

let int_iter f n = List.iter f (List.init n (fun _ -> ()))

let capture_dynarray a : dynarray_intf =
  {
    move_entry = (fun i j -> Dynarray.set a i (Dynarray.get a j));
    remove_last = (fun () -> Dynarray.remove_last a);
  }

module MakeGreedyNameGen () = struct
  type t = int option ref
  type instruction = MoveEntry of int * int | RemoveLast
  type relabeling = instruction list

  let do_instruction (a : dynarray_intf) i =
    match i with
    | MoveEntry (i, j) -> a.move_entry i j
    | RemoveLast -> a.remove_last ()

  exception Invalid_name

  let worklist = Queue.create ()
  let pool = Dynarray.create ()
  let bound_id () = Dynarray.length pool

  let create () =
    let n = ref (Some (bound_id ())) in
    Dynarray.add_last pool n;
    n

  let read_and_then n k =
    match !n with None -> raise Invalid_name | Some i -> k i

  let erase n =
    read_and_then n (fun i ->
        n := None;
        Queue.add i worklist)

  let validate n = read_and_then n (fun _ -> ())
  let is_valid n = Option.is_some !n
  let get_id n = read_and_then n (fun i -> i)
  let equal n m = get_id n = get_id m

  let rec do_erase i r =
    if i = bound_id () - 1 then (
      Dynarray.remove_last pool;
      RemoveLast :: r)
    else
      let n = Dynarray.pop_last pool in
      match !n with
      | None -> do_erase i (RemoveLast :: r)
      | Some j ->
          n := Some i;
          Dynarray.set pool i n;
          RemoveLast :: MoveEntry (i, j) :: r

  let rec compress_loop r =
    match Queue.take_opt worklist with
    | None -> r
    | Some i ->
        if i < bound_id () then compress_loop (do_erase i r)
        else compress_loop r

  let compress () = List.rev (compress_loop [])
  let relabel (a : dynarray_intf) r = List.iter (do_instruction a) r
end

module MakeStableNameGen () = struct
  type t = int option ref
  type relabeling = { move_list : int list; remove_count : int }

  exception Invalid_name

  let pool = Queue.create ()
  let bound_id () = Queue.length pool

  let create () =
    let n = ref (Some (bound_id ())) in
    Queue.add n pool;
    n

  let read_and_then n k =
    match !n with None -> raise Invalid_name | Some i -> k i

  let erase n = read_and_then n (fun _ -> n := None)
  let validate n = read_and_then n (fun _ -> ())
  let is_valid n = Option.is_some !n
  let get_id n = read_and_then n (fun i -> i)
  let equal n m = get_id n = get_id m

  let rec compress_loop q r =
    match Queue.take_opt q with
    | None -> r
    | Some n -> (
        match !n with
        | None -> compress_loop q r
        | Some j ->
            n := Some (bound_id ());
            Queue.add n pool;
            compress_loop q (j :: r))

  let compress () =
    let initial_bound_id = bound_id () in
    let r = compress_loop (queue_transfered pool) [] in
    let final_bound_id = bound_id () in
    { move_list = List.rev r; remove_count = initial_bound_id - final_bound_id }

  let relabel (a : dynarray_intf) r =
    List.iteri a.move_entry r.move_list;
    int_iter a.remove_last r.remove_count
end
