module type Namegen = Namegen_intf.Namegen

module MakeGreedyNamegen = struct
  type name = int option ref

  exception Invalid_name

  let worklist = Queue.create ()
  let pool = Dynarray.create ()

  let create () =
    let n = ref (Some (Dynarray.length pool)) in
    Dynarray.add_last pool n;
    n

  let read n k = match !n with None -> raise Invalid_name | Some i -> k i

  let erase n =
    read n (fun i ->
        n := None;
        Queue.add i worklist)

  let validate n = read n (fun _ -> ())
  let get_id n = read n (fun i -> i)
  let bound_id () = Dynarray.length pool

  let sparse_map_pop map i =
    match Hashtbl.find_opt map i with
    | None -> i
    | Some j ->
        Hashtbl.remove map i;
        j

  let rec execute_erase map i =
    if i = Dynarray.length pool - 1 then Dynarray.remove_last pool
    else
      let n = Dynarray.pop_last pool in
      match !n with
      | None -> execute_erase map i
      | Some j ->
          n := Some i;
          Dynarray.set pool i n;
          Hashtbl.add map i (sparse_map_pop map j)

  let rec compress_loop map =
    match Queue.take_opt worklist with
    | None -> ()
    | Some i ->
        if i < Dynarray.length pool then execute_erase map i;
        compress_loop map

  let compress () =
    let map = Hashtbl.create (Queue.length worklist) in
    compress_loop map;
    Hashtbl.fold (fun i j acc -> (i, j) :: acc) map []
end

module MakeStableNamegen = struct
  type name = int option ref

  exception Invalid_name

  let pool = ref (Queue.create ())

  let create () =
    let queue = !pool in
    let n = ref (Some (Queue.length queue)) in
    Queue.add n queue;
    n

  let read n k = match !n with None -> raise Invalid_name | Some i -> k i
  let erase n = read n (fun _ -> n := None)
  let validate n = read n (fun _ -> ())
  let get_id n = read n (fun i -> i)
  let bound_id () = Queue.length !pool

  let rec compress_loop from into acc =
    match Queue.take_opt from with
    | None -> acc
    | Some n -> (
        match !n with
        | None -> compress_loop from into acc
        | Some j ->
            let i = Queue.length into in
            n := Some i;
            Queue.add n into;
            compress_loop from into ((i, j) :: acc))

  let compress () =
    let temp = Queue.create () in
    let map = compress_loop !pool temp [] in
    pool := temp;
    map
end
