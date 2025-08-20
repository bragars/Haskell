remDup :: String -> [String] -> [String]
remDup _ [] = []
remDup string xs = remove string xs
  where
    remove :: String -> [String] -> [String]
    remove x [] = []
    remove x (y:ys)
      | x == y = remove x ys
      | otherwise = y: (remove x ys)



-- remDup :: String -> [String] -> [Char]
-- remDup _ [] = []
-- remDup a (x:xs) = "Hello" ++ show a ++ show x ++ show xs
-- output
-- *Main> remDup "Ta" ["To", "To", "Ta", "Ta"]
-- "Ta"
-- "To\"
-- [\"To\",\"Ta\",\"Ta\"]"

-- remDup :: String -> [String] -> [String]
-- remDup _ [] = []
-- remDup string (x:xs) = x: xs
-- output
-- *Main> remDup "Ta" ["To", "To", "Ta", "Ta"]
-- ["To","To","Ta","Ta"]