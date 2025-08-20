safediv :: Int -> Int -> Maybe Int
safediv n m = 
  if m == 0 then Nothing
  else Just (n `div` m)
