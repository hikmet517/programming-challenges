import Data.Maybe
import Data.Char
import Data.List


trim :: String -> String
trim = dropWhileEnd isSpace . dropWhile isSpace


foldStr :: String -> Int -> [String]
foldStr "" _ = []
foldStr s n = (take n s):(foldStr (drop n s) n)


getColumn :: [String] -> Int -> String
getColumn ss i = map (\s -> getElem s i) ss
  where
    getElem s i = if i < (length s) then s !! i else '?'


columnValid :: String -> Bool
columnValid s = (length (group (filter (\c -> c /= '?') s))) <= 1


foldValid :: [String] -> Bool
foldValid [] = True
foldValid foldS = all id [columnValid (getColumn foldS i) | i <- [0..n-1]]
  where
    n = length (head foldS)


processBarcode :: [Char] -> Int
processBarcode barcode = head [i | i <- [1..(length barcode)], foldValid (foldStr barcode i)]


run1 :: [String] -> Int
run1 barcodes = sum (map (\bar -> processBarcode bar) barcodes)


run2 :: [String] -> Int
run2 barcodes = processBarcode barcode
  where
    barcode = concat barcodes


main :: IO ()
main = do content <- readFile "input4.txt"
          let barcodes = lines (trim content)
          let res1 = run1 barcodes
          putStrLn (show res1) -- 8124
          let res2 = run2 barcodes
          putStrLn (show res2) -- 1574
