import Data.Bool
import Data.List
import Data.Bifunctor

splits :: [a] -> [([a], [a])]
splits [] = [([], [])]
splits (x:xs) = ([], x:xs) : map (first (x:)) (splits xs)

good :: String -> String -> Bool
good start rest = and $ zipWith compatible (complete start rest) rest
  where compatible a b = or [a == '?', b == '?', a == b]

complete :: String -> String -> String
complete start rest = go where
  -- everyone loves tying the knot
  go = start ++ zipWith (flip <$> bool <*> (== '?')) rest go

best :: String -> Int
best = maybe (error "oh no!") (+ 1) . findIndex (uncurry good) . drop 1 . splits

main :: IO ()
main = do
  i <- lines <$> readFile "input/4.txt"
  print $ sum $ best <$> i
  print $ best $ concat i
