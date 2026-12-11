import Data.Maybe
import Data.Char (isSpace)
import Data.List (dropWhileEnd, find, groupBy, sort, nub)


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


nextPoint :: Point -> Int -> Int -> Point
nextPoint p horDist verDist = ((fst p) + verDist, (snd p) + horDist)


dists :: Point -> Point -> (Int, Int)
dists p1 p2 = ((fst p2) - (fst p1), (snd p2) - (snd p1))


getCorners :: Point -> Point -> [Point]
getCorners p1 p2 = [p1, p2, p3, p4]
  where
    p3 = nextPoint p2 (-verDist) (horDist)
    p4 = nextPoint p3 (-horDist) (-verDist)
    verDist = (fst ds)
    horDist = (snd ds)
    ds = (dists p1 p2)


cornersAreValid :: [Point] -> [Point] -> Bool
cornersAreValid trees corners = all (\p -> elem p trees) corners


processTwoPoints :: [Point] -> Point -> Point -> Maybe [Point]
processTwoPoints trees p1 p2 = if valid then Just (sort corners) else Nothing
  where
    valid = cornersAreValid trees corners
    corners = getCorners p1 p2


processPair :: [Point] -> (Point, Point) -> Maybe [Point]
processPair trees pair = processTwoPoints trees (fst pair) (snd pair)


getPairs :: [Point] -> [(Point,Point)]
getPairs ps = [(p1,p2) | p1 <- ps, p2 <- ps, p1 < p2]


run :: [Point] -> Int
run trees = length (nub (filter (\ls -> (length ls) > 0) (sort (map (\pair -> fromMaybe [] (processPair trees pair)) (getPairs trees)))))


main :: IO ()
main = do content <- readFile "input3.txt"
          let forest = lines (trim content)
          let trees = getTreePoints forest
          let res = run trees
          putStrLn (show res) -- 1620 (slow)
