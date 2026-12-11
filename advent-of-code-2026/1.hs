import Data.Maybe
import Data.List
import qualified Data.Map as Map hiding (take)


freqs :: Ord a => [a] -> Map.Map a Int
freqs xs = freqs' xs Map.empty
  where
    freqs' [] m = m
    freqs' (x:xs) m = freqs' xs m'
      where m' = Map.insert x freq m
              where freq = (fromMaybe 0 (Map.lookup x m)) + 1


getIdsFreqsSorted :: [Int] -> [(Int, Int)]
getIdsFreqsSorted ids = sortOn snd (Map.toList (freqs ids))


run1 :: [Int] -> Int
run1 ids = product (fst (unzip (take 3 (reverse (getIdsFreqsSorted ids)))))


run2 :: [Int] -> Int
run2 ids = product (fst (unzip (take 3 (getIdsFreqsSorted ids))))


main :: IO ()
main = do content <- readFile "input1.txt"
          let ids = map (\s -> read s :: Int) (lines content)
          let res1 = run1 ids
          putStrLn (show res1) -- 208811148
          let res2 = run2 ids
          putStrLn (show res2) -- 36672000
