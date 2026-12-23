module Main where

data Tree a = Leaf | Node (Tree a) a (Tree a)

insert :: Ord a => a -> Tree a -> Tree a
insert x Leaf = Node Leaf x Leaf
insert x t@(Node l v r)
  | x < v = Node (insert x l) v r
  | x > v = Node l v (insert x r)
  | otherwise = t

toList :: Tree a -> [a]
toList Leaf = []
toList (Node l v r) = toList l ++ [v] ++ toList r

instance Foldable Tree where
  foldr _ z Leaf = z
  foldr f z (Node l v r) = foldr f (f v (foldr f z r)) l

main :: IO ()
main = do
  let t = foldr insert Leaf [5, 2, 8, 1, 9, 3 :: Int]
  print (toList t)
  print (sum t, maximum t)
