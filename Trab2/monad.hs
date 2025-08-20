main = do
  putStrLn "Demo to show maybe function in Haskell !!"
  putStrLn "calling maybe function and printing result "
  let value1 = 1
  let value2 = 2
  let value3 = 3
  let value4 = 4
  let value5 = 5
  putStrLn "Result for all variable is ::;"
  let result1 = maybe False odd (Just value1)
  print("result for value 1 is :", result1)
  let result2 = maybe False odd (Just value2)
  print("result for value 2 is :", result2)
  let result3 = maybe False odd (Just value3)
  print("result for value 3 is :", result3)
  let result4 = maybe False odd (Just value4)
  print("result for value 4 is :", result4)
  let result5 = maybe False odd (Just value5)
  print("result for value 5 is :", result5)


-- stack runhaskell monad.hs
