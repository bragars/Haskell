columnsNumber :: [[u]] -> Int
columnsNumber [[]] = 0
columnsNumber (x:xs) = length x

rowsNumber :: [[u]] -> Int
rowsNumber [[]] = 0
rowsNumber xs = length xs

prod :: [Int] -> [Int] -> [Int]
prod [] _ = []
prod _ [] = []
prod (x:xs) (y:ys) 
  | length xs > 0 && length ys > 0 = x * y : prod xs ys
  | otherwise = x * y : []

multiply :: [Int] -> [[Int]] -> [Int]
multiply [] [] = []
multiply [] ([]:_) = []
multiply (_:[]) [] = []
multiply x ys = sum (prod x (map head ys)) : multiply x (map tail ys)

equalRows :: [[Int]] -> [[Int]] -> [[Int]]
equalRows [] _ = []
equalRows _ [] = []
equalRows (x:xs) ys = multiply x ys : equalRows xs ys

multiplicacaoMatricial :: [[Int]] -> [[Int]] -> [[Int]]
multiplicacaoMatricial [] _ = []
multiplicacaoMatricial [[]] _ = [[]]
multiplicacaoMatricial _ [[]] = [[]]
multiplicacaoMatricial xs ys
  | length xs == length ys = equalRows xs ys
  | columnsNumber xs == rowsNumber ys = [[]]
  | rowsNumber xs == columnsNumber ys = [[]]
