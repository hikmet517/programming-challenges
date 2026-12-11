import Data.List


splitOn :: Eq a => [a] -> [a] -> [[a]]
splitOn [] _ = error "Delimiter cannot be empty"
splitOn delim str = f str []
  where
    f [] acc = [reverse acc]
    f s@(x:xs) acc =
      case stripPrefix delim s of
        Just rest -> reverse acc : f rest []
        Nothing   -> f xs (x : acc)


generateStr :: String -> Int -> String
generateStr seed len = f 1 seed
  where
    f i acc = if (length acc) >= len then acc else f (i+1) (acc ++ reverse (take i (drop (i-1) acc)))


run :: String -> Int -> Int -> String
run seed start len = take len (drop (start-1) (generateStr seed (start + len)))


main :: IO ()
main = do content <- readFile "input8.txt"
          let ls = lines content
          let seed = (splitOn ": " (ls !! 0)) !! 1
          let start = read ((splitOn ": " (ls !! 1)) !! 1) :: Int
          let len = read ((splitOn ": " (ls !! 2)) !! 1) :: Int
          let res = run seed start len
          putStrLn (show res)
