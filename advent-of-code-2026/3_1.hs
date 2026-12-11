import Data.Maybe
import Data.Char (isSpace)
import Data.List (dropWhileEnd, find, groupBy, sortOn)


trim :: String -> String
trim = dropWhileEnd isSpace . dropWhile isSpace


type Point = (Int, Int)


getTreePoints :: [[Char]] -> [Point]
getTreePoints forest = process forest 0 0 []
  where
    process [] _ _ _ = []
    process (row:rows) i j trees = (processRow row i j) ++ process rows (i+1) j trees
      where
        processRow [] _ _ = []
        processRow (cell:cells) i j
          | cell == '#' = (i,j):(processRow cells i (j+1))
          | otherwise   = processRow cells i (j+1)


groupByRow :: [Point] -> [[Point]]
groupByRow trees = groupBy (\a b -> (fst a) == (fst b)) sorted
  where
    sorted = sortOn fst trees


groupByCol :: [Point] -> [[Point]]
groupByCol trees = groupBy (\a b -> (snd a) == (snd b)) sorted
  where
    sorted = sortOn snd trees


getTreesByCol :: [[Point]] -> Int -> [Point]
getTreesByCol colGroups col = fromMaybe [] (find (\a -> (snd (head a)) == col) colGroups)


processRowPair :: (Point, Point) -> [[Point]] -> Int
processRowPair rowPair colGroups = count
  where
    count = sum (map (\x -> (length x) - 1) groups)
    groups = groupByRow (colPsForP1 ++ colPsForP2)
    colPsForP1 = filter (\p -> (verDist p p1) == n) (getTreesByCol colGroups (snd p1))
    colPsForP2 = filter (\p -> (verDist p p2) == n) (getTreesByCol colGroups (snd p2))
    p1 = fst rowPair
    p2 = snd rowPair
    n = horDist p1 p2
    horDist p1 p2 = abs ((snd p1) - (snd p2))
    verDist p1 p2 = abs ((fst p1) - (fst p2))


processRowPairs :: [(Point, Point)] -> [[Point]] -> Int
processRowPairs rowPairs colGroups = sum (map (\p -> processRowPair p colGroups) rowPairs)


getPairs :: [Point] -> [(Point,Point)]
getPairs ps = [(p1,p2) | p1 <- ps, p2 <- ps, p1 < p2]


processRowGroup :: [Point] -> [[Point]] -> Int
processRowGroup rowGroup colGroups = processRowPairs (getPairs rowGroup) colGroups


run :: [[Point]] -> [[Point]] -> Int
run rowGroups colGroups = div (sum (map (\rg -> processRowGroup rg colGroups) rowGroups)) 2


main :: IO ()
main = do content <- readFile "input3.txt"
          let forest = lines (trim content)
          let trees = getTreePoints forest
          let treesGroupedByRow = groupByRow trees
          let treesGroupedByCol = groupByCol trees
          let res = run treesGroupedByRow treesGroupedByCol
          putStrLn (show res) -- 334
