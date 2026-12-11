import Data.List


intToDigits :: Integer -> [Integer]
intToDigits 0 = [0]
intToDigits n = f (abs n) []
  where
    f 0 acc = acc
    f x acc = f (x `div` 10) ((x `mod` 10) : acc)


isPalindrome :: Integer -> Bool
isPalindrome x = digits == reverse digits
  where
    digits = intToDigits x


reverseInt :: Integer -> Integer
reverseInt x = f x 0
  where
    f 0 acc = acc
    f x acc = f (x `div` 10) (acc * 10 + (x `mod` 10))


reverseAndAdd :: Integer -> Integer
reverseAndAdd x = x + (reverseInt x)


isLychrel :: Integer -> Bool
isLychrel x = f x 0
  where
    f x i
      | i >= 50 = True
      | isPalindrome next = False
      | otherwise = f next (i+1)
      where
        next = reverseAndAdd x


main :: IO ()
main = putStrLn (show res)
  where
    res = sum (map fromEnum (map isLychrel [1..10000]))
