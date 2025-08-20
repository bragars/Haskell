prod :: Num u => [u] -> [u] -> [u]
prod [] _ = []
prod _ [] = []
prod (x:xs) (y:ys) 
  | length xs > 0 && length ys > 0 = x * y : prod xs ys
  | otherwise = x * y : []

anotherProd :: Num u => [u] -> [u] -> [u] -> [u]
anotherProd x ys zs 
  | not(length zs == 0) = [sum (prod x ys), sum (prod x zs)]
  | otherwise = [sum (prod x ys)]

multiply :: Num u => [u] -> [[u]] -> [u]
multiply [] [] = []
multiply [] ([]:_) = []
multiply (_:[]) [] = []
multiply x ys 
  | not (length ys == 1) = anotherProd x (map head ys) (map head (map tail ys))
  | otherwise = anotherProd x (map head ys) []

equalRows :: Num u => [[u]] -> [[u]] -> [[u]]
equalRows [] _ = []
equalRows _ [] = []
equalRows (x:xs) ys = multiply x ys : equalRows xs ys

equalColumnsRows :: Num u => [u] -> [[u]] -> u
equalColumnsRows [] _ = 0
equalColumnsRows _ [] = 0
equalColumnsRows (x:xs) (y:ys) = sum(prod [x] y) + equalColumnsRows xs ys

equalRowsColumns :: Num u => [[u]] -> [[u]] -> [[u]]
equalRowsColumns [] _ = []
equalRowsColumns _ [] = []
equalRowsColumns (x:xs) ys = productt x (head ys) : equalRowsColumns xs ys

productt :: Num u => [u] -> [u] -> [u]
productt _ [] = []
productt x (y:ys)
  | length ys > 0 = head x * y : productt x ys
  | otherwise = head x * y : []

multiplicacaoMatricial :: Num u => [[u]] -> [[u]] -> [[u]]
multiplicacaoMatricial [] _ = []
multiplicacaoMatricial [[]] _ = [[]]
multiplicacaoMatricial _ [[]] = [[]]
multiplicacaoMatricial xs ys
  | length xs == length ys = equalRows xs ys
  | length xs < length ys = [[equalColumnsRows (head xs) ys]]
  | length xs > length ys = equalRowsColumns xs ys
