-- 4) (Valor da questão: 2,0 pontos) 
-- defina uma função que recebe uma lista de strings como entrada e computa uma lista de pares 
-- de (String, Int) representando o histograma de seus elementos:

-- caso42 = sort (histograma ["Batata"]) == [("Batata", 1)]
-- caso43 = sort (histograma ["Tomate", "Pepino", "Cenoura", "Tomate"]) == sort [("Tomate", 2),("Pepino", 1),("Cenoura", 1)]
-- caso44 = sort (histograma ["Mamão", "Mamão", "Mamão", "Mamão"]) == sort [("Mamão", 4)]
-- caso45 = sort (histograma ["Chocolate", "Bolo", "Chocolate", "Bolo", "Bolo", "Chocolate"]) == sort [("Chocolate", 3), ("Bolo", 3)]

quantity :: [String] -> String -> Int -> Int
quantity (a:as) b c
        | b `elem` as = c + quantity as b c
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
wordsData =  ["Chocolate", "Bolo", "Chocolate", "Bolo", "Bolo", "Chocolate"]
histograma :: [String] -> [(String, Int)]
histograma [] = []
histograma (string:strings)
        | string `elem`    strings = (string, quantity strings string 1) : histograma (remDup string strings)
        | string `notElem` strings = (string, 1) : histograma strings
        
-- histograma (remDup string strings)
