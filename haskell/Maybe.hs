module Main where

import Data.Char (isDigit)

safeDiv :: Int -> Int -> Maybe Int
safeDiv _ 0 = Nothing
safeDiv a b = Just (a `div` b)

parseInt :: String -> Maybe Int
parseInt s | not (null s) && all isDigit s = Just (read s)
           | otherwise = Nothing

calc :: String -> String -> Maybe Int
calc a b = do
  x <- parseInt a
  y <- parseInt b
  safeDiv x y

main :: IO ()
main = mapM_ (print . uncurry calc) [("100", "5"), ("1", "0"), ("x", "2")]
