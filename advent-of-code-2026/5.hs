import Data.Char
import Data.List
import Control.Monad (replicateM)


data Button = InsertButton Int | MulButton Int | DivButton Int |
              ReplaceButton Int Int | OctalButton | BkspButton
              deriving Show

type Screen = [Int]


trim :: String -> String
trim = dropWhileEnd isSpace . dropWhile isSpace


intToDigits :: Int -> [Int]
intToDigits 0 = [0]
intToDigits n = f (abs n) []
  where
    f 0 acc = acc
    f x acc = f (x `div` 10) ((x `mod` 10) : acc)


digitsToInt :: [Int] -> Int
digitsToInt = foldl' (\acc d -> acc * 10 + d) 0


insertToScreen :: Int -> Screen -> Screen
insertToScreen num [] = [num]
insertToScreen num [0] = [num]
insertToScreen num screen = screen ++ [num]


multiplyScreen :: Int -> Screen -> Screen
multiplyScreen num screen = intToDigits ((digitsToInt screen) * num)


divideScreen :: Int -> Screen -> Screen
divideScreen num screen = intToDigits ((digitsToInt screen) `div` num)


replaceAll :: Eq a => a -> a -> [a] -> [a]
replaceAll old new = map (\x -> if x == old then new else x)


replaceScreen :: Int -> Int -> Screen -> Screen
replaceScreen x y screen = (replaceAll x y screen)


toOctalDigits :: Int -> [Int]
toOctalDigits 0 = [0]
toOctalDigits n = f (abs n) []
  where
    f 0 acc = acc
    f x acc = f (x `div` 8) ((x `mod` 8) : acc)


octalScreen :: Screen -> Screen
octalScreen screen = toOctalDigits (digitsToInt screen)


deleteScreen :: Screen -> Screen
deleteScreen [] = [0]
deleteScreen [x] = [0]
deleteScreen screen = reverse (tail (reverse screen))


splitString :: String -> Char -> [String]
splitString s d = f s d ""
  where
    f [] _ acc = [acc]
    f (c:cs) d acc
      | c == d    = acc:(f cs d "")
      | otherwise = f cs d (acc++[c])


cleanButtonStr :: String -> String
cleanButtonStr s = filter (\c -> c /= '[' && c /= ']') s


makeButton :: String -> Button
makeButton "[bksp]" = BkspButton
makeButton "[oct]" = OctalButton
makeButton s
  | elem '*' s = MulButton (read (tail (cleanButtonStr s)))
  | elem '/' s = DivButton (read (tail (cleanButtonStr s)))
  | elem '-' s && elem '>' s = ReplaceButton (nums !! 0) (nums !! 1)
  | otherwise = InsertButton (read (cleanButtonStr s))
    where
      numsStr = splitString (filter (\c -> c /= '>') (cleanButtonStr s)) '-'
      nums = map read numsStr


processButton :: Screen -> Button -> Screen
processButton screen button = case button of
  InsertButton x -> insertToScreen x screen
  MulButton x -> multiplyScreen x screen
  DivButton x -> divideScreen x screen
  ReplaceButton x y -> replaceScreen x y screen
  OctalButton -> octalScreen screen
  BkspButton -> deleteScreen screen


processButtons :: [Button] -> Int
processButtons buttons = digitsToInt (foldl processButton [0] buttons)


run1 :: [Button] -> Int
run1 buttons = sum (nub (map processButtons buttonCombs))
  where
    buttonCombs = concat [(replicateM i buttons) | i<-[0..3]]


run2 :: [Button] -> Int
run2 buttons = sum (map digitsToInt (f buttons [[0]] []))
  where
    f :: [Button] -> [Screen] -> [Screen] -> [Screen]
    f buttons [] seen = seen
    f buttons stack@(scr:scrs) seen = f buttons (scrs ++ (vals \\ seen)) (union seen vals)
      where
        vals = nub (filter (\x -> (length x) <= 4) (map (processButton (head stack)) buttons))


main :: IO ()
main = do content <- readFile "input5.txt"
          let buttons = map makeButton (words (trim content))
          let res1 = run1 buttons
          putStrLn (show res1) -- 19096
          let res2 = run2 buttons
          putStrLn (show res2) -- 40829482
