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

anotherProd :: [Int] -> [Int] -> [Int] -> [Int]
anotherProd x ys zs 
  | not(zs == []) = [sum (prod x ys), sum (prod x zs)]
  | otherwise = [sum (prod x ys)]

multiply :: [Int] -> [[Int]] -> [Int]
multiply [] [] = []
multiply [] ([]:_) = []
multiply (_:[]) [] = []
multiply x ys 
  | not (length ys == 1) = anotherProd x (map head ys) (map head (map tail ys))
  | otherwise = anotherProd x (map head ys) []

equalRows :: [[Int]] -> [[Int]] -> [[Int]]
equalRows [] _ = []
equalRows _ [] = []
equalRows (x:xs) ys = multiply x ys : equalRows xs ys

equalColumnsRows :: [[Int]] -> [[Int]] -> [[Int]]
equalColumnsRows [] _ = []
equalColumnsRows _ [] = []
equalColumnsRows (x:xs) (y:ys) = prod [x] y : equalColumnsRows xs ys

multiplicacaoMatricial :: [[Int]] -> [[Int]] -> [[Int]]
-- multiplicacaoMatricial [] _ = []
-- multiplicacaoMatricial [[]] _ = [[]]
-- multiplicacaoMatricial _ [[]] = [[]]
multiplicacaoMatricial xs ys
  | rowsNumber xs == rowsNumber ys = equalRows xs ys
  | columnsNumber xs == rowsNumber ys = equalColumnsRows xs ys
  | rowsNumber xs == columnsNumber ys = [[]]

