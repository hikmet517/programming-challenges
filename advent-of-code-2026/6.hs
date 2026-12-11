import Data.Char
import Data.List
import qualified Data.Map as Map
import Data.Maybe


trim :: String -> String
trim = dropWhileEnd isSpace . dropWhile isSpace


splitString :: String -> Char -> [String]
splitString s d = f s d ""
  where
    f [] _ acc = [acc]
    f (c:cs) d acc
      | c == d    = acc:(f cs d "")
      | otherwise = f cs d (acc++[c])


parseLine :: String -> (Int, [Int])
parseLine line = (left, right)
  where
    s = splitString line '-'
    left = read (s !! 0) :: Int
    right = map (\x -> read x :: Int) (splitString (s !! 1) ',')


type Graph = [(Int, Int)]


parseContent :: String -> Graph
parseContent content = sort (f lst [])
  where
    lst = map parseLine (lines (trim content))
    f [] acc = acc
    f (x:xs) acc = f xs (acc ++ leftToRight ++ rightToLeft)
      where
        leftToRight = (map (\y -> ((fst x), y)) (snd x))
        rightToLeft = (map (\y -> (y, (fst x))) (snd x))


removeNode :: Graph -> Int -> Graph
removeNode graph id = filter (\x -> (fst x) /= id && (snd x) /= id) graph


removeNodes :: Graph -> [Int] -> Graph
removeNodes graph ids = foldl' removeNode graph ids


getDegree :: Graph -> Int -> Int
getDegree graph id = length (filter (\x -> (fst x) == id) graph)


getDegrees :: Graph -> [(Int, Int)]
getDegrees graph = map (\id -> (id, getDegree graph id)) ids
  where
    ids = nub (map fst graph)


run1 :: Graph -> Int
run1 graph = if (length maxDegrees) == 1 then head maxDegrees else run1 (removeNodes graph corners)
  where
    ids = nub (map fst graph)
    maxDegrees = fst (unzip (filter (\x -> (snd x) == 4) (getDegrees graph)))
    corners = filter (\x -> (getDegree graph x) == 2) ids


main :: IO ()
main = do content <- readFile "input6.txt"
          let graph = parseContent (trim content)
          let res1 = run1 graph
          putStrLn (show res1) -- 1625 (slow)
