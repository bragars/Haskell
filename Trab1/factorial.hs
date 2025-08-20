import System.IO

multBy4 :: (Integer, Integer) -> (Integer, Integer)
multBy4 (0, 0) = (0, 0)
multBy4 (x, y) = (x * 2, y * 2)

-- numbers = [(1, 2), (3, 4)]
-- mult :: [(Integer, Integer)] -> [Char]
-- mult (a:as)= "Hello" ++ show a ++ show as
-- output -> Hello (1,2) [3,4]

-- numbers = [(1, 2), (3, 4)]
-- mult :: [(Integer, Integer)] -> [(Integer, Integer)]
-- mult (a:as) = multBy4 a : as
-- output [(2,4),(3,4)]

-- numbers = [(1, 2), (3, 4)]
-- mult :: [(Integer, Integer)] -> [(Integer, Integer)]
-- mult (a:as) = multBy4 a : mult as
-- output [(2,4),(6,8)*** Exception: factorial.hs:19:1-33: Non-exhaustive patterns in function mult

numbers = [(1, 2), (3, 4)]
mult :: [(Integer, Integer)] -> [(Integer, Integer)]
mult [] = []
mult (a:as) = multBy4 a : mult as
-- output [(2,4),(6,8)]

type Person   = String
type Book     = String
type Database = [(Person, Book)]

exampleBase = [("Alice", "Postman Pat"), ("Anna", "All Alone"), ("Alice", "Postman")]

books :: Database -> Person -> [Book]
books [] _  = []
books ((person, book):as) p
        | p == person = books as p
        | otherwise = books as p


-- books ((person, book):as) p = show "hello" ++ " " ++ person ++ " " ++ book ++ " " ++ p
-- "\"hello\" Alice Postman Pat Alice"

foo :: [[a]] -> [[a]]
foo [] = [[]]
foo (xs:xss) = [ y : ys | y <- xs, ys <- foo xss]
