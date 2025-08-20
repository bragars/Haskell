remDup :: [String] -> [String]
remDup [] = []
remDup (x:xs) = x: (remDup (remove x xs))
  where
    remove :: String -> [String] -> [String]
    remove x [] = []
    remove x (y:ys)
      | x == y = remove x ys
      | otherwise = y: (remove x ys)
