-- 7) (Valor da questão: 1,5 ponto, sendo 0.5 ponto para cada letra) 
-- Considere a representação de matrizes como lista de listas em que cada elemento da lista é uma lista 
-- que representa uma linha da matriz. Com base nisso, determine as seguintes funções:
--  a) some duas matrizes
--  b) compute a transposta de duas matrizes 
--  c) compute a multiplicação de duas matrizes
-- OBSERVAÇÃO: considere que os inputs são válidos (ou seja, as matrizes são válidas e as suas dimensões são compatíveis para soma e multiplicação)


-- Note that Num is not a type, but a typeclass; types that are numeric, and so support basic arithmetic
oneDimensionSum :: Num u => [u] -> [u] -> [u]
oneDimensionSum [] _ = []
oneDimensionSum _ [] = []
oneDimensionSum (x:xs) (y:ys) = x + y : oneDimensionSum xs ys

somaMatricial :: Num u => [[u]] -> [[u]] -> [[u]]
somaMatricial [] _ = []
somaMatricial _ [] = []
somaMatricial [[]] _ = [[]]
somaMatricial _ [[]] = [[]]
somaMatricial (x:xs) (y:ys) 
  | length xs > 0 && length ys > 0 = oneDimensionSum x y : somaMatricial xs ys
  | otherwise = oneDimensionSum x y : []

-- caso71a = null (somaMatricial [] [])
-- caso72a = somaMatricial [[1,2,3]] [[3,2,1]] == [[4,4,4]]
-- caso73a = somaMatricial [[1,2,3],[4,5,6]] [[-1,-2,-3],[-4,-5,-6]] == [[0,0,0],[0,0,0]]
-- caso74a = somaMatricial [[3]] [[4]] == [[7]]
-- caso75a = somaMatricial [[1],[2],[3]] [[4],[5],[6]] == [[5],[7],[9]]

matrizTransposta :: Num u => [[u]] -> [[u]]
matrizTransposta ([]:_) = []
matrizTransposta xs
  | length xs > 0 = (map head xs) : matrizTransposta (map tail xs)
  | otherwise = []

-- caso71b = null (matrizTransposta [])
-- caso72b = matrizTransposta [[1,2,3]] == [[1],[2],[3]]
-- caso73b = matrizTransposta [[1],[2],[3]] == [[1,2,3]]
-- caso74b = matrizTransposta [[1,2,3],[4,5,6],[7,8,9]] == [[1,4,7],[2,5,8],[3,6,9]] 

columnsNumber :: [[u]] -> Int
columnsNumber [[]] = 0
columnsNumber (x:xs) = length x

rowsNumber :: [[u]] -> Int
rowsNumber [[]] = 0
rowsNumber xs = length xs

prod :: [Int] -> [Int] -> Int
prod [] _ = 0
prod _ [] = 0
prod (x:xs) (y:ys) = x * y + prod xs ys

multiply :: [Int] -> [[Int]] -> [Int]
multiply [] [] = []
multiply [] ([]:_) = []
multiply (_:[]) [] = []
multiply x ys
  | length ys > 1 = prod x (map head ys) : []
  | otherwise = prod x (map head ys) : []

-- [[19,22,*** Exception: Prelude.head: empty list
-- [1,2] [5,6],[7,8]
-- [1,2] [5,6],[7,8]

equalRows :: [[Int]] -> [[Int]] -> [[Int]]
equalRows [] _ = []
equalRows _ [] = []
equalRows (x:xs) ys = multiply x ys : equalRows xs ys

-- [[1,2]  [[5,6],[7,8]]
-- [[3,4]] [[5,6],[7,8]]

multiplicacaoMatricial :: [[Int]] -> [[Int]] -> [[Int]]
multiplicacaoMatricial [] _ = []
multiplicacaoMatricial _ [] = []  
multiplicacaoMatricial [[]] _ = [[]]
multiplicacaoMatricial _ [[]] = [[]]
multiplicacaoMatricial xs ys
  | length xs == length ys = equalRows xs ys
  | columnsNumber xs == rowsNumber ys = [[]]
  | rowsNumber xs == columnsNumber ys = [[]]


-- caso71c = null (multiplicacaoMatricial [] [])
-- caso72c = multiplicacaoMatricial [[1,2],[3,4]] [[5,6],[7,8]] == [[19,22],[43,50]]
-- caso73c = multiplicacaoMatricial [[1]] [[2]] == [[2]]
-- caso74c = multiplicacaoMatricial [[1,2,3]] [[4],[5],[6]] == [[32]]
-- caso75c = multiplicacaoMatricial [[1],[2],[3]] [[4,5,6]] == [[4,5,6],[8,10,12],[12,15,18]]

-- testeExercicio7a = and [caso71a, caso72a, caso73a, caso74a, caso75a]
-- testeExercicio7b = and [caso71b, caso72b, caso73b, caso74b]
-- testeExercicio7c = and [caso71c, caso72c, caso73c, caso74c, caso75c]
