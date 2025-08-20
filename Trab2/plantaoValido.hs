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

plantao1 :: Plantao
plantao1 =
  [ (6, [Medicar med6]),
    (8, [Medicar med4]),
    (17, [Medicar med4]),
    (22, [Medicar med7])
  ]

plantao2 :: Plantao
plantao2 =
  [ (6, [Medicar med6]),
    (8, [Medicar med4]),
    (17, [Medicar med4, Comprar med7 30]),
    (22, [Medicar med7])
  ]

plantao3 :: Plantao
plantao3 =
  [ (6, [Medicar med6, Medicar med9]),
    (8, [Medicar med2, Medicar med4]),
    (17, [Medicar med4, Comprar med7 30]),
    (22, [Medicar med7])
  ]

plantaoInvalido1 :: Plantao
plantaoInvalido1 =
  [ (6, [Medicar med6, Medicar med9]),
    (8, [Medicar med2, Medicar med4]),
    (22, [Medicar med7]),
    -- Invalido: não está em horario crescente
    (17, [Medicar med4, Comprar med7 30])
  ]

plantaoInvalido2 :: Plantao
plantaoInvalido2 =
  [ (6, [Medicar med6, Medicar med9]),
    (8, [Medicar med2, Medicar med4]),
    -- Invalido: comprar o mesmo medicamento no horário
    (17, [Medicar med4, Comprar med4 30]),
    (22, [Medicar med7])
  ]

plantaoInvalido3 :: Plantao
plantaoInvalido3 =
  [ (6, [Medicar med6, Medicar med9]),
    -- Invalido: ordem dos medicamentos não está ordenada
    (8, [Medicar med4, Medicar med2]),
    (17, [Medicar med4, Comprar med7 30]),
    (22, [Medicar med7])
  ]

plantaoInvalido4 :: Plantao
plantaoInvalido4 =
  [ (6, [Medicar med6]),
    -- Invalido: comprar o mesmo medicamento no horário
    (8, [Comprar med4 20, Medicar med4, Medicar med8]),
    (17, [Medicar med4]),
    (22, [Medicar med7, Medicar med8]),
    (23, [Medicar med8])
  ]


type Medicamento = String
type Quantidade = Int
type EstoqueMedicamentos = [(Medicamento, Quantidade)]

type Horario = Int
type Prescricao = (Medicamento, [Horario])
type Receituario = [Prescricao]
type PlanoMedicamento = [(Horario, [Medicamento])]

{-

  QUESTÃO 6  VALOR: 1,0 ponto,

  Um plantão é válido se, e somente se, todas as seguintes condições são satisfeitas:

  1. Os horários da lista são distintos e estão em ordem crescente;
  2. Não há, em um mesmo horário, ocorrência de compra e medicagem de um mesmo medicamento (e.g. `[Comprar m1, Medicar m1 x]`);
  3. Para cada horário, as ocorrências de Medicar estão ordenadas lexicograficamente.

  Defina a função "plantaoValido" que verifica as propriedades acima e cujo tipo é dado abaixo:

 -}

type Plantao = [(Horario, [Cuidado])]
data Cuidado = Comprar Medicamento Quantidade | Medicar Medicamento

isComprar :: Cuidado -> Bool
isComprar (Comprar _ _) = True
isComprar _ = False

isMedicar :: Cuidado -> Bool
isMedicar (Medicar _) = True
isMedicar _ = False

medicarGetMedicamento :: Cuidado -> String
medicarGetMedicamento (Medicar medicamento) = medicamento

comprarGetMedicamento :: Cuidado -> String
comprarGetMedicamento (Comprar medicamento _) = medicamento

separateMedicar :: [Cuidado] -> [String]
separateMedicar [] = []
separateMedicar (x:xs)
  | isMedicar x = medicarGetMedicamento (x) : separateMedicar (xs)
  | otherwise = separateMedicar xs

isSorted :: (Ord a) => [a] -> Bool
isSorted [] = True
isSorted [x] = True
isSorted (x:y:xs)
  | x <= y = isSorted (y:xs)
  | otherwise = False

separateComprar :: [Cuidado] -> [String]
separateComprar [] = []
separateComprar (x:xs)
  | isComprar x = comprarGetMedicamento (x) : separateComprar (xs)
  | otherwise = separateComprar xs

separateSchedule :: Plantao -> [Int]
separateSchedule [] = []
separateSchedule (x:xs) = fst x : separateSchedule xs

cuidadoIsValid :: [String] -> [String] -> Bool
cuidadoIsValid [] _ = True
cuidadoIsValid (x:xs) y
  | x `elem` y = False
  | otherwise = cuidadoIsValid xs y

plantaoValido :: Plantao -> Bool
plantaoValido [] = True
plantaoValido (x:xs)
  | isSorted (separateSchedule (x:xs)) && isSorted (separateMedicar (snd x)) && 
    cuidadoIsValid (separateComprar (snd x)) (separateMedicar (snd x)) = plantaoValido (xs)
  | otherwise = False

instance Show Cuidado where
  show (Comprar m q) =
    "Comprar "
      ++ Prelude.show q
      ++ " comprimido(s) do medicamento: "
      ++ m
  show (Medicar m) = "Ministrar medicamento: " ++ m

--------------------- EXERCÍCIO 6 ---------------------
-- caso6_1 = plantaoValido plantao1

-- caso6_2 = plantaoValido plantao2

-- caso6_3 = plantaoValido plantao3

-- caso6_4 = not (plantaoValido plantaoInvalido1)

-- caso6_5 = not (plantaoValido plantaoInvalido2)

-- caso6_6 = not (plantaoValido plantaoInvalido3)

-- caso6_7 = not (plantaoValido plantaoInvalido4)

-- testeExercicio6 = and [caso6_1, caso6_2, caso6_3, caso6_4, caso6_5, caso6_6, caso6_7]



-- plantaoInvalido3 :: Plantao
-- plantaoInvalido3 =
--   [ (6, [Medicar med6, Medicar med9]),
--     -- Invalido: ordem dos medicamentos não está ordenada
--     (8, [Medicar med4, Medicar med2]),
--     (17, [Medicar med4, Comprar med7 30]),
--     (22, [Medicar med7])
--   ]

-- plantaoInvalido4 :: Plantao
-- plantaoInvalido4 =
--   [ (6, [Medicar med6]),
--     -- Invalido: comprar o mesmo medicamento no horário
--     (8, [Comprar med4 20, Medicar med4, Medicar med8]),
--     (17, [Medicar med4]),
--     (22, [Medicar med7, Medicar med8]),
--     (23, [Medicar med8])
--   ]
