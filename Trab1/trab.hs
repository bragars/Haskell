-- Intruções:
-- -  Não importe nenhuma biblioteca EXCETO se na descrição do exercício estiver explícito.

module Root.Exercicios.Exercicios where
import Data.List

-- 1) (Valor da questão: 1,0 ponto) 
-- Defina uma função que retorne o maior entre quatro inteiros.

maior4 :: Int -> Int -> Int -> Int -> Int
maior4 0 0 0 0 = 0
maior4 a b c d 
            | a >= b && a >= c && a >= d = a
            | b >= a && b >= c && b >= d = b
            | c >= a && c >= b && c >= d = c
            | d >= a && d >= b && d >= c = d

-- 2) (Valor da questão: 1,0 ponto) 
-- Defina uma função que receba uma nota e retorne a menção do aluno.
-- Não se preocupe com a validação do input. A nota sempre será um Número entre 0.0 (inclusive) e 10.0 (inclusive).
-- Considere a seguinte tabela para tradução da menção:
-- De 9 a 10 -> "SS"
-- De 7 a 8.9 -> "MS"
-- De 5 a 6.9 -> "MM"
-- De 3 a 4.9 -> "MI"
-- De 0.1 a 2.9 -> "II"
-- De 0 -> "SR"

type Grade = Float
type Category = [Char]
type Grades = [(Grade, Grade, Category)]
degrees :: Grades
degrees = [(0.0, 2.9 , "II"), (3.0, 4.9 , "MI"), (5.0, 6.9 , "MM"), (7.0, 8.9 , "MS"), (9.0, 10.0, "SS")]

findGrade :: Grades -> Grade -> Category
findGrade [] _  = []
findGrade _ 0  = "SR"
findGrade ((firstValue, secondValue, category):as) grade
        | grade >= firstValue && grade <= secondValue = category
        | otherwise = findGrade as grade

converterNotaParaMencao :: Float -> String
converterNotaParaMencao value | value <= 0 = "SR"
                              | otherwise = findGrade degrees value

-- 3) (Valor da questão: 1,0 ponto) 
-- defina uma função que retorna um booleano indicando se uma lista de inteiros é decrescente ou não:

isDecrescente :: [Int] -> Bool
isDecrescente [] = True
isDecrescente (value:values)
        | length values == 0 = True
        | value > head values = isDecrescente values
        | otherwise = False


-- 4) (Valor da questão: 2,0 pontos) 
-- defina uma função que recebe uma lista de strings como entrada e computa uma lista de pares 
-- de (String, Int) representando o histograma de seus elementos:

quantity :: [String] -> String -> Int
quantity [] _ = 0
quantity (a:as) b
        | b == a = 1 + quantity as a
        | b `elem` as = quantity as b
        | otherwise = 0

remDup :: String -> [String] -> [String]
remDup _ [] = []
remDup string xs = remove string xs
  where
    remove :: String -> [String] -> [String]
    remove x [] = []
    remove x (y:ys)
      | x == y = remove x ys
      | otherwise = y: (remove x ys)

wordsData :: [String]
wordsData =  ["Tomate", "Pepino", "Cenoura", "Tomate"]
histograma :: [String] -> [(String, Int)]
histograma [] = []
histograma (string:strings)
        | string `elem`    strings = (string, 1 + quantity strings string) : histograma (remDup string strings)
        | string `notElem` strings = (string, 1) : histograma strings

-- 5)(Valor da questão: 1,5 ponto) 
-- Defina a função myZipWith que tem como parâmetros uma função binária (que tem dois parâmetros) e duas listas, 
-- retornando uma lista de valores resultantes da aplicação dessa função nos elementos correspondentes dessas 
-- listas:null $ myZipWith (+) [1,2] []

myZipWith :: (a -> b -> c) -> [a] -> [b] -> [c]
myZipWith _ [] [] = []
myZipWith function xs ys = [ function x y | (x,y) <- zip xs ys ]

-- 6) (Valor da questão: 2,0 ponto) 
-- Resolva em Haskell o seguinte problema: a partir de duas notas das provas de cada aluno,
-- determinar a lista dos alunos aprovados, com suas respectivas médias. O resultado deve estar
-- ordenado crescentemente pela média aritmética das notas. A aprovação ocorre se, e somente se, tal
-- média é maior ou igual a cinco.
-- OBSERVAÇÃO: especificamente para este exercício, você pode importar as funções de ordenaçao de listas (como 'sort' ou 'sortBy') se achar necessário.

extractFirst :: (a, b, c) -> a
extractFirst (a,_,_) = a

extractSecond :: (a, b, c) -> b
extractSecond (_,b,_) = b

extractThird :: (a, b, c) -> c
extractThird (_,_,c) = c
 
transformElement :: String -> Float -> Float -> (Student, Grade')
transformElement a b c = (a, ((b+c)/2))

type Grade' = Float
type Student = String
type Passed =  (Student, String)
type Grades' = [(Student, Grade', Grade')]

sorting array = sortBy (\(a,b,c) (d,e,f) -> compare (b+c) (e+f) ) array

studentsData = [("Primeiro",9,10),("Segundo",8,9),("Penultimo",6,7),("Ultimo",5,5),("Reprovado",4,5)]

checkStudentsGrades :: Grades' -> [(Student, Grade')]
checkStudentsGrades [] = []
checkStudentsGrades (x:xs)
        | (extractSecond x) >= 0 && (extractThird x) >= 0 &&  (extractSecond x + extractThird x) / 2.0 >= 5
          = transformElement (extractFirst x) (extractSecond x) (extractThird x) : checkStudentsGrades xs
        | otherwise = checkStudentsGrades xs

aprovadosOrdemDeMedia :: Grades' -> [(Student, Grade')]
aprovadosOrdemDeMedia [] = []
aprovadosOrdemDeMedia xs = checkStudentsGrades (sorting xs)

-- 7) (Valor da questão: 1,5 ponto, sendo 0.5 ponto para cada letra) 
-- Considere a representação de matrizes como lista de listas em que cada elemento da lista é uma lista 
-- que representa uma linha da matriz. Com base nisso, determine as seguintes funções:
--  a) some duas matrizes
--  b) compute a transposta de duas matrizes 
--  c) compute a multiplicação de duas matrizes
-- OBSERVAÇÃO: considere que os inputs são válidos (ou seja, as matrizes são válidas e as suas dimensões são compatíveis para soma e multiplicação)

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

matrizTransposta :: Num u => [[u]] -> [[u]]
matrizTransposta ([]:_) = []
matrizTransposta xs
  | length xs > 0 = (map head xs) : matrizTransposta (map tail xs)
  | otherwise = []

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
