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
   QUESTÃO 3  VALOR: 1,0 ponto

   Defina a função "consultarMedicamento", cujo tipo é dado abaixo e que, a partir de 
   um medicamento e de 
   um estoque de medicamentos, 
   retorne a quantidade desse medicamento no estoque.
   Se o medicamento não existir, retorne 0.
-}

type Medicamento = String
type Quantidade = Int
type EstoqueMedicamentos = [(Medicamento, Quantidade)]

type Horario = Int
type Prescricao = (Medicamento, [Horario])
type Receituario = [Prescricao]

removeMaybe :: Maybe Int -> Int
removeMaybe Nothing = 0
removeMaybe (Just a) = a

consultarMedicamento :: Medicamento -> EstoqueMedicamentos -> Quantidade
consultarMedicamento _ [] = 0
consultarMedicamento m em = removeMaybe (lookup m em)

--------------------- EXERCÍCIO 3 ---------------------
-- med6 = "Pantoprazol"
-- estoque1 = [(med4, 10), (med6, 5), (med7, 0)]
-- caso3_1 = consultarMedicamento med6 estoque1 == 5

-- caso3_2 = consultarMedicamento "Aas" estoque1 == 0

-- testeExercicio3 = and [caso3_1, caso3_2]
