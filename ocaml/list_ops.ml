let rec fold f acc = function
  | [] -> acc
  | x :: xs -> fold f (f acc x) xs

type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

let rec depth = function
  | Leaf -> 0
  | Node (l, _, r) -> 1 + max (depth l) (depth r)

let () =
  let total = fold ( + ) 0 [ 1; 2; 3; 4; 5 ] in
  Printf.printf "sum = %d\n" total;
  Printf.printf "depth = %d\n" (depth (Node (Node (Leaf, 1, Leaf), 2, Leaf)))
