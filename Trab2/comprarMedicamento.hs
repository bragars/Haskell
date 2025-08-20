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

estoque1 :: EstoqueMedicamentos
estoque1 = [(med4, 10), (med6, 5), (med7, 0)]

estoque2 :: EstoqueMedicamentos
estoque2 = [(med4, 10), (med6, 5), (med7, 10)]

estoque3 :: EstoqueMedicamentos
estoque3 = [(med4, 10), (med6, 50), (med7, 10), (med8, 20)]


type Medicamento = String
type Quantidade = Int
type EstoqueMedicamentos = [(Medicamento, Quantidade)]

type Horario = Int
type Prescricao = (Medicamento, [Horario])
type Receituario = [Prescricao]

-- adicionarMedicamento :: Medicamento -> Quantidade -> EstoqueMedicamentos -> EstoqueMedicamentos
-- adicionarMedicamento _ _ [] = []
-- adicionarMedicamento m q ems = ems : (m, q)

sorting :: Ord a => [a] -> [a]
sorting [] = []
sorting [x] = [x]
sorting (x:xs) = insert $ sorting xs
  where insert [] = [x]
        insert (y:ys)
          | x < y = x : y : ys
          | otherwise = y : insert ys

atualizarMedicamentos :: Medicamento -> Quantidade -> (Medicamento, Quantidade) -> EstoqueMedicamentos
atualizarMedicamentos m q em = em : [(m, q)]

comprarMedicamento2 :: Medicamento -> Quantidade -> EstoqueMedicamentos -> EstoqueMedicamentos
-- comprarMedicamento2 _ _ [] = []
comprarMedicamento2 m q (em:ems)
  | m == (fst em) = (fst em, q) : ems
  | m /= (fst em) && (ems /= []) = em : comprarMedicamento2 m q ems
  | otherwise = atualizarMedicamentos m q em

comprarMedicamento :: Medicamento -> Quantidade -> EstoqueMedicamentos -> EstoqueMedicamentos
comprarMedicamento _ _ [] = []
comprarMedicamento m q em = sorting $ comprarMedicamento2 m q em


-- varrer Estoque de Medicamentos 
-- achar medicamento dentro de Estoque de Medicamentos
-- atualizar quantidade de medicamento
-- otherwise 
  -- otherwise apenas após o final da list
  -- adicionar medicamento e quantidade

-- se existir mais de um medicamento com o mesmo nome em Estoque de Medicamentos?


-- med1 :: Medicamento
-- med1 = "Alprazolam"

-- med2 :: Medicamento
-- med2 = "Pantoprazol"

-- estoque :: EstoqueMedicamentos
-- estoque = [(med1, 30), (med2, 1)]

-- data Cuidado = 
--   Comprar Medicamento Quantidade | 
--   Medicar Medicamento

-- *Main> comprarMedicamento "Alprazolam" 4 estoque
-- [("Alprazolam",4),("Pantoprazol",1)]

-- *Main> comprarMedicamento "Pantoprazol" 4 estoque
-- [("Alprazolam",30),("Pantoprazol",4)]

-- *Main> comprarMedicamento "Alprazol" 4 estoque
-- [("Alprazolam",30),("Pantoprazol",1),("Alprazol",4)]
