import Data.List
import Data.Maybe


type Node = String
data Instruction = Constant Int Int | Relative Node Int Int | Middle Node Node deriving Show


splitOn :: Eq a => [a] -> [a] -> [[a]]
splitOn [] _ = error "Delimiter cannot be empty"
splitOn delim str = f str []
  where
    f [] acc = [reverse acc]
    f s@(x:xs) acc =
      case stripPrefix delim s of
        Just rest -> reverse acc : f rest []
        Nothing   -> f xs (x : acc)


parseInstruction :: String -> (Node, Instruction)
parseInstruction s
  | isInfixOf " from " rest = (name, parseRel)
  | isPrefixOf "at " rest = (name, parseConst)
  | isPrefixOf "between " rest = (name, parseMid)
  where
    (name:rest:_) = splitOn " is " s
    parseRel = Relative node relX relY
      where
        (rels:node:_) = splitOn " from " rest
        (relX:relY:_) = map (\x -> read (fromMaybe x (stripPrefix "+" x)) :: Int) (splitOn "," rels)
    parseConst = Constant coordX coordY
      where
        (coordX:coordY:_) = map (\x->read x :: Int) (splitOn "," ((splitOn "at " rest) !! 1))
    parseMid = Middle node1 node2
      where
        (node1:node2:_) = splitOn " and " ((splitOn "between " rest) !! 1)


getInstruction :: Node -> [(Node, Instruction)] -> Instruction
getInstruction n inss = snd (head (filter (\x -> (fst x) == n) inss))


solveNode :: Node -> [(Node, Instruction)] -> (Int, Int)
solveNode n inss = case (getInstruction n inss) of
  Constant x y -> (x,y)
  Relative next x y -> (nextX + x, nextY + y)
    where (nextX, nextY) = solveNode next inss
  Middle next1 next2 -> ((node1X + next2X) `div` 2, (node1Y + next2Y) `div` 2)
    where (node1X, node1Y) = solveNode next1 inss
          (next2X, next2Y) = solveNode next2 inss


main :: IO ()
main = do content <- readFile "input7.txt"
          let inss = map parseInstruction (lines content)
          let res1 = solveNode "SHOVEL" inss
          putStrLn (show res1) -- (19379,10762)
