import Data.Maybe

med1 :: Medicamento
med1 = "Adera"

med2 :: Medicamento
med2 = "Alprazolam"

med3 :: Medicamento
med3 = "Donepezila"

med4 :: Medicamento
med4 = "Lactulona"

med5 :: Medicamento
med5 = "Mirtazapina"

med6 :: Medicamento
med6 = "Pantoprazol"

med7 :: Medicamento
med7 = "Patz"

med8 :: Medicamento
med8 = "Quetiapina"

med9 :: Medicamento
med9 = "Xarelto"

estoque :: EstoqueMedicamentos
estoque = [(med1, 30), (med2, 1)]

estoque1 :: EstoqueMedicamentos
estoque1 = [(med4, 10), (med6, 5), (med7, 0)]

estoque2 :: EstoqueMedicamentos
estoque2 = [(med4, 10), (med6, 5), (med7, 10)]

estoque3 :: EstoqueMedicamentos
estoque3 = [(med4, 10), (med6, 50), (med7, 10), (med8, 20)]

receituario1 :: Receituario
receituario1 = [(med4, [8, 17]), (med6, [6]), (med7, [22])]

receituario2 :: Receituario
receituario2 = [(med4, [8, 17]), (med6, [6]), (med7, [22]), (med8, [8, 22, 23])]

receituarioInvalido1 :: Receituario
-- Invalido: horário não está ordenado de forma crescente
receituarioInvalido1 = [(med4, [22, 10])]

receituarioInvalido2 :: Receituario
-- Invalido: medicamentos não estão ordenbados de forma crescente
receituarioInvalido2 = [(med4, [8, 17]), (med6, [6]), (med7, [22]), (med2, [8, 22, 23])]

receituarioInvalido3 :: Receituario
-- Invalido: medicamentos não estão ordenbados de forma crescente
receituarioInvalido3 = [(med4, [8, 17]), (med3, [6]), (med7, [22])]

receituarioInvalido4 :: Receituario
-- Invalido: horário não estão ordenbados de forma crescente
receituarioInvalido4 = [(med4, [8, 17]), (med6, [6]), (med7, [22]), (med8, [8, 23, 22])]

plano1 :: PlanoMedicamento
plano1 = [(6, [med6]), (8, [med4]), (17, [med4]), (22, [med7])]

plano2 :: PlanoMedicamento
plano2 = [(6, [med6]), (8, [med4, med8]), (17, [med4]), (22, [med7, med8]), (23, [med8])] :: [(Int, [String])]

planoInvalido1 :: PlanoMedicamento
-- Invalido: horário não está ordenado de forma crescente
planoInvalido1 = [(8, [med4]), (6, [med6]), (17, [med4]), (22, [med7])]

planoInvalido2 :: PlanoMedicamento
-- Invalido: medicamentos não estão ordenbados de forma crescente
planoInvalido2 = [(6, [med6]), (8, [med8, med4]), (17, [med4]), (22, [med7, med8]), (23, [med8])] :: [(Int, [String])]

planoInvalido3 :: PlanoMedicamento
-- Invalido: medicamentos não estão ordenbados de forma crescente
planoInvalido3 = [(6, [med6]), (8, [med4, med8]), (17, [med4]), (22, [med8, med7]), (23, [med8])] :: [(Int, [String])]

planoInvalido4 :: PlanoMedicamento
-- Invalido: horário não está ordenado de forma crescente
planoInvalido4 = [(6, [med6]), (8, [med4, med8]), (17, [med4]), (23, [med8]), (22, [med7, med8])] :: [(Int, [String])]

{-
  QUESTÃO 5  VALOR: 1,0 ponto, sendo 0,5 para cada função.

  Um receituário é válido se, e somente se, 
  todos os medicamentos são distintos
  estão ordenados lexicograficamente 
  e, para cada medicamento, seus horários também estão ordenados e são distintos.

  Inversamente, um plano de medicamentos é válido se, e somente se, 
  todos seus horários também estão ordenados
  e são distintos,
  e para cada horário, os medicamentos são 
  distintos e são ordenados lexicograficamente

  Defina as funções "receituarioValido" e "planoValido" 
  que verifiquem as propriedades acima e cujos tipos são dados abaixo:
 -}

type Medicamento = String
type Quantidade = Int
type EstoqueMedicamentos = [(Medicamento, Quantidade)]

type Horario = Int
type Prescricao = (Medicamento, [Horario])
type Receituario = [Prescricao]
type PlanoMedicamento = [(Horario, [Medicamento])]

isNotDuplicated :: Medicamento -> Receituario -> Bool
isNotDuplicated _ [] = True
isNotDuplicated x y = not (isJust (lookup x y))

scheduleIsSorted :: [Int] -> Bool
scheduleIsSorted [] = True
scheduleIsSorted (value:values)
  | length values == 0 = True
  | value < head values = scheduleIsSorted values
  | otherwise = False

receituarioValido :: Receituario -> Bool
receituarioValido [] = True
receituarioValido (r:rs)
  | isNotDuplicated (fst r) rs && scheduleIsSorted (snd r) = receituarioValido rs
  | otherwise = False

isSorted :: (Ord a) => [a] -> Bool
isSorted [] = True
isSorted [x] = True
isSorted (x:y:xs)
  | x <= y = isSorted (y:xs)
  | otherwise = False

planoValido :: PlanoMedicamento -> Bool
planoValido [] = True
planoValido [x] = True
planoValido (x:y:xs)
  | isSorted (fst x : [fst y]) && isSorted (snd x) = planoValido (y:xs)
  | otherwise = False

-- Couldn't match expected type `[Medicamento] with actual type `Bool'

--------------------- EXERCÍCIO 5a ---------------------
-- [(med4, [8, 17]), (med6, [6]), (med7, [22])]
-- caso5_1a = receituarioValido receituario1

-- [(med4, [8, 17]), (med6, [6]), (med7, [22]), (med8, [8, 22, 23])]
-- caso5_2a = receituarioValido receituario2

-- [(med4, [22, 10])]
-- caso5_3a = not $ receituarioValido receituarioInvalido1

-- [(med4, [8, 17]), (med6, [6]), (med7, [22]), (med2, [8, 22, 23])]
-- caso5_4a = not $ receituarioValido receituarioInvalido2

-- [(med4, [8, 17]), (med3, [6]), (med7, [22])]
-- caso5_5a = not $ receituarioValido receituarioInvalido3

-- [(med4, [8, 17]), (med6, [6]), (med7, [22]), (med8, [8, 23, 22])]
-- caso5_6a = not $ receituarioValido receituarioInvalido4


--------------------- EXERCÍCIO 5b ---------------------
-- caso5_1b = planoValido plano1

-- caso5_2b = planoValido plano1

-- caso5_3b = not $ planoValido planoInvalido1

-- caso5_4b = not $ planoValido planoInvalido2

-- caso5_5b = not $ planoValido planoInvalido3

-- caso5_6b = not $ planoValido planoInvalido4

-- safeTail ((:) x xs) = xs  -- (3)
-- https://stackoverflow.com/questions/47486433/haskell-pattern-matching-in-safetail-function
-- safeTail (3:2:1:[])
