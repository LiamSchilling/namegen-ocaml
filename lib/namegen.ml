module type Namegen = Namegen_intf.Namegen

module MakeGreedyNamegen = struct
  type name = int option ref
  type relabeling = (int * int) list

  exception Invalid_name

  let worklist = Queue.create ()
  let pool = Dynarray.create ()
  let bound_id () = Dynarray.length pool

  let create () =
    let n = ref (Some (bound_id ())) in
    Dynarray.add_last pool n;
    n

  let read n k = match !n with None -> raise Invalid_name | Some i -> k i

  let erase n =
    read n (fun i ->
        n := None;
        Queue.add i worklist)

  let validate n = read n (fun _ -> ())
  let get_id n = read n (fun i -> i)
  let equal n m = get_id n = get_id m

  let rec execute_erase r i =
    if i = bound_id () - 1 then (
      Dynarray.remove_last pool;
      r)
    else
      let n = Dynarray.pop_last pool in
      match !n with
      | None -> execute_erase r i
      | Some j ->
          n := Some i;
          Dynarray.set pool i n;
          (i, j) :: r

  let rec compress_loop r =
    match Queue.take_opt worklist with
    | None -> r
    | Some i ->
        if i < bound_id () then compress_loop (execute_erase r i)
        else compress_loop r

  let compress () = List.rev (compress_loop [])

  let rec relabel ~move r =
    match r with
    | [] -> ()
    | (i, j) :: r' ->
        move ~from:j ~into:i;
        relabel ~move r'
end

module MakeStableNamegen = struct
  type name = int option ref
  type relabeling = int list

  exception Invalid_name

  let pool = Queue.create ()
  let bound_id () = Queue.length pool

  let create () =
    let n = ref (Some (bound_id ())) in
    Queue.add n pool;
    n

  let read n k = match !n with None -> raise Invalid_name | Some i -> k i
  let erase n = read n (fun _ -> n := None)
  let validate n = read n (fun _ -> ())
  let get_id n = read n (fun i -> i)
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
    let q = Queue.create () in
    Queue.transfer pool q;
    List.rev (compress_loop q [])

  let rec relabel_loop ~move r i =
    match r with
    | [] -> ()
    | j :: r' ->
        move ~from:j ~into:i;
        relabel_loop ~move r' (i + 1)

  let rec relabel ~move r = relabel_loop ~move r 0
end
