product :: [Integer] -> Integer
product [] = 1
product f = foldl (*) 1 f