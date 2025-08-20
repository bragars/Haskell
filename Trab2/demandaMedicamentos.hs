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

{-
  QUESTÃO 4  VALOR: 1,0 ponto

  Defina a função "demandaMedicamentos", cujo tipo é dado abaixo e que 
  computa a demanda de todos os medicamentos por um dia a partir do receituario. 
  O retorno é do tipo 
  EstoqueMedicamentos e deve ser 
  ordenado lexicograficamente pelo nome do medicamento.

  Dica: Observe que o receituario 
  lista cada remédio e os horários em que ele deve ser tomado no dia.
  Assim, 
  a demanda de cada remédio já está latente no receituario, 
  bastando contar a quantidade de vezes que cada remédio é tomado.
-}

type Medicamento = String
type Quantidade = Int
type EstoqueMedicamentos = [(Medicamento, Quantidade)]

type Horario = Int
type Prescricao = (Medicamento, [Horario])
type Receituario = [Prescricao]

-- consomeMedicamento :: Medicamento -> EstoqueMedicamentos -> EstoqueMedicamentos
-- consomeMedicamento _ [] = []
-- consomeMedicamento m (em:ems)
--   | m == (fst em) = (fst em, (snd em - 1)) : ems
--   | m /= (fst em) && (ems /= []) = em : consomeMedicamento m ems
--   | otherwise = []

-- changePosition :: String -> [String] -> [String]
-- changePosition a b = b:a
-- -- "B", "A", "[D, C]"
-- -- [A, B, D, C]

sorting :: Ord a => [a] -> [a]
sorting [] = []
sorting [x] = [x]
sorting (x:xs) = insert $ sorting xs
  where insert [] = [x]
        insert (y:ys)
          | x < y = x : y : ys
          | otherwise = y : insert ys

calculaDemanda :: Receituario -> EstoqueMedicamentos
calculaDemanda [] = []
calculaDemanda (r:rs) = (fst r, length (snd r)) : calculaDemanda rs

demandaMedicamentos :: Receituario -> EstoqueMedicamentos
demandaMedicamentos [] = []
demandaMedicamentos r = calculaDemanda (sorting r)

--------------------- EXERCÍCIO 4 ---------------------
-- med4 = "Lactulona"
-- receituario1 = [(med4, [8, 17]), (med6, [6]), (med7, [22])]
-- caso4_1 = demandaMedicamentos receituario1 == [(med4, 2), (med6, 1), (med7, 1)]

-- caso4_2 = demandaMedicamentos receituario2 == [(med4, 2), (med6, 1), (med7, 1), (med8, 3)]

-- testeExercicio4 = and [caso4_1, caso4_2]

-- Necessita apenas ordenar lexicograficamente

-- insertAt "b" 1 ["a", "c"]

-- (insertAt x (length (x:xs) - length (xs))
-- receituario2 = [("Lactulona",[8,17]),("Pantoprazol",[6]),("Patz",[22]),("Quetiapina",[8,22,23]), ("Dema", [2])]