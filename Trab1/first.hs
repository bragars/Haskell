#!/usr/bin/env stack
-- stack --resolver lts-13.7 script
import Data.List

main :: IO ()
main = putStrLn "Hello World"

doubleMe :: Int -> Int
doubleMe x = x * x

maxi :: Int -> Int -> Int
maxi n m | n >= m = n
         | otherwise = m

min :: Int -> Int -> Int
min n m | n <= m = n
        | otherwise = m

factorial :: Int -> Int
factorial x | x == 0 || x == 1 = 1
            | otherwise = x * factorial(x - 1)

allEqual :: Int -> Int -> Int -> Int -> Bool
allEqual a b c d | (a == b) && (b == c) && (c == d) = True
                 | otherwise = False

sales :: Int -> Int
sales n = n + 3

totalSales :: Int -> Int
totalSales n | (n == 0) = sales 0
             | otherwise = totalSales(n-1) + sales n

maxSales :: Int -> Int
maxSales 0 = sales 0
maxSales n = maxi (maxSales (n-1))(sales n)

-- weekSales :: Int -> Int -> Int
-- weekSales s 0 | s == sales 0 = 1
--               | otherwise = 0
-- weekSales s n | (sales n == s) = 1 + weekSales(n - 1)
--               | otherwise = weekSales s (n - 1)

-- average sales
-- averageSales 

-- sumSquares x y = sqX + sqY  
--   where sqX = x * x        
--         sqY = y * y

-- sumList
sumList :: [Int] -> Int
sumList [] = 0
sumList (a:as) = a + sumList as

-- doubleListNumbers
-- findElement
-- filterElements
-- sumPairs
-- insertionsort

-- Defina uma função que retorne o maior entre quatro inteiros.
maior4 :: Int -> Int -> Int -> Int -> Int
maior4 0 0 0 0 = 0
maior4 a b c d 
            | a >= b && a >= c && a >= d = a
            | b >= a && b >= c && b >= d = b
            | c >= a && c >= b && c >= d = c
            | d >= a && d >= b && d >= c = d

-- caso11 = maior4 0 0 0 0 == 0
-- caso12 = maior4 0 1 0 0 == 1
-- caso13 = maior4 3 3 3 2 == 3
-- caso14 = maior4 3 2 1 4 == 4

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

-- caso21 = converterNotaParaMencao 10 == "SS"
-- caso22 = converterNotaParaMencao 9.5 == "SS"
-- caso23 = converterNotaParaMencao 8.9 == "MS"
-- caso24 = converterNotaParaMencao 7 == "MS"
-- caso25 = converterNotaParaMencao 5 == "MM"
-- caso26 = converterNotaParaMencao 3.9 == "MI"
-- caso27 = converterNotaParaMencao 2.5 == "II"
-- caso28 = converterNotaParaMencao 0.1 == "II"
-- caso29 = converterNotaParaMencao 0 == "SR"

-- 3) (Valor da questão: 1,0 ponto) 
-- defina uma função que retorna um booleano indicando se uma lista de inteiros é decrescente ou não:

isDecrescente :: [Int] -> Bool
isDecrescente [] = True
isDecrescente (value:values)
        | length values == 0 = True
        | value > head values = isDecrescente values
        | otherwise = False

-- caso31 = isDecrescente []
-- caso32 = isDecrescente [2]
-- caso33 = isDecrescente [3,2,1]
-- caso34 = not (isDecrescente [3,2,1,4]) @
-- caso35 = not (isDecrescente [3,2,1,1]) @
-- caso36 = not (isDecrescente [1,1,1,1])
-- caso37 = isDecrescente [35,7,4,0,-3]

-- [3,2,1] deve retornar True
-- [3,2,1,1] deve retornar False  


-- 4) (Valor da questão: 2,0 pontos) 
-- defina uma função que recebe uma lista de strings como entrada e computa uma lista de pares 
-- de (String, Int) representando o histograma de seus elementos:

-- caso42 = sort (histograma ["Batata"]) == [("Batata", 1)]
-- caso43 = sort (histograma ["Tomate", "Pepino", "Tomate"]) == sort [("Tomate", 2),("Pepino", 1)]
-- caso44 = sort (histograma ["Mamão", "Mamão", "Mamão", "Mamão"]) == sort [("Mamão", 4)]
-- 4) (Valor da questão: 2,0 pontos) 
-- defina uma função que recebe uma lista de strings como entrada e computa uma lista de pares 
-- de (String, Int) representando o histograma de seus elementos:

-- caso42 = sort (histograma ["Batata"]) == [("Batata", 1)]
-- caso43 = sort (histograma ["Tomate", "Pepino", "Cenoura", "Tomate"]) == sort [("Tomate", 2),("Pepino", 1),("Cenoura", 1)]
-- caso44 = sort (histograma ["Mamão", "Mamão", "Mamão", "Mamão"]) == sort [("Mamão", 4)]
-- caso45 =   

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
-- listas:

-- caso51 = null $ myZipWith (+) [1,2] []
-- caso52 = null $ myZipWith (+) [] [1,2]
-- caso53 = myZipWith (+) [1,2] [1,2] == [2,4]
-- caso54 = myZipWith (+) [1,2,3] [1,2] == [2,4]
-- caso55 = myZipWith (+) [1,2] [1,2,3] == [2,4]
-- caso56 = myZipWith (+) [7,5,3,1] [1,3,5,7] == [8,8,8,8]
-- testeExercicio5 = and [caso51, caso52, caso53, caso54, caso55, caso56]

-- myZipWith :: (a -> b -> c) -> [a] -> [b] -> [c] -- função binária (que tem dois parâmetros) e duas listas
-- myZipWith = 

-- https://stackoverflow.com/questions/33684201/rewriting-zipwith-function-using-list-comprehension

myZipWith :: (a -> b -> c) -> [a] -> [b] -> [c]
myZipWith _ [] [] = []
myZipWith function xs ys = [ function x y | (x,y) <- zip xs ys ]

-- 6) (Valor da questão: 2,0 ponto) 
-- Resolva em Haskell o seguinte problema: a partir de duas notas das provas de cada aluno,
-- determinar a lista dos alunos aprovados, com suas respectivas médias. O resultado deve estar
-- ordenado crescentemente pela média aritmética das notas. A aprovação ocorre se, e somente se, tal
-- média é maior ou igual a cinco.
-- OBSERVAÇÃO: especificamente para este exercício, você pode importar as funções de ordenaçao de listas (como 'sort' ou 'sortBy') se achar necessário.

-- caso61 = null $ aprovadosOrdemDeMedia []
-- caso62 = aprovadosOrdemDeMedia [("Alberto",6,8)] == [("Alberto", (6+8)/2.0)]
-- caso63 = null (aprovadosOrdemDeMedia [("Alberto",0,9.9)])
-- caso64 = aprovadosOrdemDeMedia [("Alberto",5,5)] == [("Alberto", (5+5)/2.0)]
-- caso65 = aprovadosOrdemDeMedia [("Alberto",0,10)] == [("Alberto", (0+10)/2.0)]

-- caso66 = aprovadosOrdemDeMedia [("Primeiro",9,10),("Segundo",8,9),("Penultimo",6,7),("Ultimo",5,5),("Reprovado",4,5)] == [("Ultimo",(5+5)/2),("Penultimo",(6+7)/2),("Segundo",(8+9)/2),("Primeiro",(9+10)/2)]

-- testeExercicio6 = and [caso61, caso62, caso63, caso64, caso65, caso66]
-- aprovadosOrdemDeMedia xs = [ x + y | (x,y) <- xs]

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

-- sortBy (\(a,_) (b,_) -> compare a b) [(2, "world"), (4, "!"), (1, "Hello")]
-- [(1,"Hello"),(2,"world"),(4,"!")]

-- *Main Data.List> sortBy (\(a,b,c) (d,e,f) -> compare (b + c) (e + f) ) [("Primeiro",9,10),("Segundo",8,9)]
-- [("Reprovado",4,5),("Ultimo",5,5),("Penultimo",6,7),("Segundo",8,9),("Primeiro",9,10)]

prod :: Int -> [Int] -> [Int]
prod _ [] = []
prod x (y:ys) 
  | length ys > 0 = x * y : prod x ys
  | otherwise = x * y : []