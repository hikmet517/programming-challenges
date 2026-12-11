import Data.Char (isSpace)
import Data.List (dropWhileEnd)
import Data.Maybe
import Data.List
import qualified Data.Map as Map hiding (take)


trim :: String -> String
trim = dropWhileEnd isSpace . dropWhile isSpace


findNext :: String -> Char -> (String, Int)
findNext (w:ws) ins = findNext' (ws ++ [w]) ins 1
  where
    findNext' (w:ws) ins c = if w == ins then (w:ws, c) else findNext' (ws ++ [w]) ins (c + 1)


run1 :: String -> String -> Int
run1 wps prog = run1' wps prog 0
  where
    run1' _ "" acc = acc
    run1' wps (p:ps) acc = run1' wps' ps (acc + count)
      where
        wps' = fst res
        count = snd res
        res = findNext wps p


freqs :: Ord a => [a] -> Map.Map a Int
freqs xs = freqs' xs Map.empty
  where
    freqs' [] m = m
    freqs' (x:xs) m = freqs' xs m'
      where m' = Map.insert x freq m
              where freq = (fromMaybe 0 (Map.lookup x m)) + 1


findDistances :: String -> String -> [(String, Int)]
findDistances prog waypoints = reverse sorted
  where
    sorted = (sortOn snd counts)
    counts = (map (findNext waypoints) prog)


selectWaypoint :: [(String, Int)] -> Map.Map Char Int -> Maybe (String, Int)
selectWaypoint [] _ = Nothing
selectWaypoint (d:dists) freqs
  | Map.null freqs = Nothing
  | otherwise = case Map.lookup (head (fst d)) freqs of
                  Nothing -> selectWaypoint dists freqs
                  Just x  -> if x == 0 then selectWaypoint dists freqs else Just d


run2 :: String -> String -> Int
run2 prog waypoints = run2' (nub prog) waypoints (freqs prog) 0
  where
    run2' prog wps frqs acc = case (selectWaypoint (findDistances prog wps) frqs) of
      Nothing -> acc
      Just x  -> run2' prog (fst x) frqs' (acc + (snd x))
        where
          frqs' = Map.update (\x -> Just (x-1)) (head (fst x)) frqs


main :: IO ()
main = do content <- readFile "input2.txt"
          let prog = trim content
          let waypoints = "roygbv"
          let res1 = run1 waypoints prog
          putStrLn (show res1) -- 3773
          let res2 = run2 prog waypoints
          putStrLn (show res2) -- 6151
