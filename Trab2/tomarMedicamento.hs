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

-- isNothing :: Maybe a -> Bool

type Medicamento = String
type Quantidade = Int
type EstoqueMedicamentos = [(Medicamento, Quantidade)]

type Horario = Int
type Prescricao = (Medicamento, [Horario])
type Receituario = [Prescricao]

{-
  QUESTÃO 2, VALOR: 1,0 ponto

  Defina a função "tomarMedicamento", cujo tipo é dado abaixo e que, a partir de 
  um medicamento e 
  de um estoque de medicamentos, 
  retorna um novo estoque de medicamentos, resultante de 1 comprimido
  do medicamento ser ministrado ao paciente. 

  Se o medicamento não existir no estoque, Nothing deve ser retornado. 
  Caso contrário, deve se retornar Just v, onde v é o novo estoque.
-}

-- tomarMedicamento :: Medicamento -> EstoqueMedicamentos -> Maybe EstoqueMedicamentos
-- tomarMedicamento _ [] = []
-- tomarMedicamento m (em:ems)
--   | m == (fst em) = (fst em, (snd em - 1)) : ems
--   | m /= (fst em) && (ems /= []) = em : tomarMedicamento m ems
--   | otherwise = Nothing


--------------------- EXERCÍCIO 2 ---------------------
-- med4 = "Lactulona"
-- estoque1 = [(med4, 10), (med6, 5), (med7, 0)]
-- caso2_1 = tomarMedicamento med4 estoque1 == Just [(med4, 9), (med6, 5), (med7, 0)]

-- [(med4, 10), (med6, 5), (med7, 0)]
-- (med4, 9), (med6, 5), (med7, 0)

-- caso2_2 = isNothing (tomarMedicamento med8 estoque1)
-- testeExercicio2 = and [caso2_1, caso2_2]

consomeMedicamento :: Medicamento -> EstoqueMedicamentos -> EstoqueMedicamentos
consomeMedicamento _ [] = []
consomeMedicamento m (em:ems)
  | m == (fst em) = (fst em, (snd em - 1)) : ems
  | m /= (fst em) && (ems /= []) = em : consomeMedicamento m ems
  | otherwise = []

tomarMedicamento :: Medicamento -> EstoqueMedicamentos -> Maybe EstoqueMedicamentos
tomarMedicamento _ [] = Just []
tomarMedicamento m em
  | isJust (lookup m em) = Just (consomeMedicamento m em)
  | otherwise = Nothing

-- Prelude> lookup a [("Adera", 2),("Alp", 3)]
-- Just 2

-- isNothing (lookup 3 [(1,'A'),(2,'B'),(3,'C')])
