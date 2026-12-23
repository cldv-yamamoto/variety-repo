module Main where

quicksort :: Ord a => [a] -> [a]
quicksort []     = []
quicksort (p:xs) = quicksort [x | x <- xs, x < p] ++ [p] ++ quicksort [x | x <- xs, x >= p]

main :: IO ()
main = do
  print (quicksort [5, 3, 8, 1, 9, 2, 7 :: Int])
  print (quicksort "functional")
  print (take 10 fibs)
  where fibs = 0 : 1 : zipWith (+) fibs (tail fibs) :: [Integer]
