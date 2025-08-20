import Data.List

extractFirst :: (a, b, c) -> a
extractFirst (a,_,_) = a

extractSecond :: (a, b, c) -> b
extractSecond (_,b,_) = b

extractThird :: (a, b, c) -> c
extractThird (_,_,c) = c
 
transformElement :: String -> Float -> Float -> (Student, Grade')
transformElement a b c = (a, ((b+c)/2))
-- transformElement a b c = (a, ("(" ++ show b ++ "+" ++ show c ++ ")" ++ "/" ++ "2.0"))

type Grade' = Float
type Student = String
type Passed =  (Student, String)
type Grades' = [(Student, Grade', Grade')]

-- sorting :: Grades' -> [(Student, Grade')]
sorting array = sortBy (\(a,b) (d,e) -> compare b e ) array

studentsData = [("Primeiro",9,10),("Segundo",8,9),("Penultimo",6,7),("Ultimo",5,5),("Reprovado",4,5)]

aprovadosOrdemDeMedia :: Grades' -> [(Student, Grade')]
aprovadosOrdemDeMedia [] = []
aprovadosOrdemDeMedia (x:xs)
        | (extractSecond x) >= 0 && (extractSecond x) >= 5 && (extractThird x) >= 0 && (extractThird x) >=5 = transformElement (extractFirst x) (extractSecond x) (extractThird x) : sorting (aprovadosOrdemDeMedia xs)
        | otherwise = sorting (aprovadosOrdemDeMedia xs)

-- sortBy (\(a,_) (b,_) -> compare a b) [(2, "world"), (4, "!"), (1, "Hello")]
-- [(1,"Hello"),(2,"world"),(4,"!")]

-- *Main Data.List> sortBy (\(a,b,c) (d,e,f) -> compare (b + c) (e + f) ) [("Primeiro",9,10),("Segundo",8,9)]
-- [("Reprovado",4,5),("Ultimo",5,5),("Penultimo",6,7),("Segundo",8,9),("Primeiro",9,10)]
