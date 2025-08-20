module Main where

import LexLE
import ParLE
import AbsLE
--import Interpreter2
import Interpreter

import ErrM

main = do
  interact calc
  putStrLn ""

calc s = 
  let Ok e = pExp (myLexer s) 
    in show (eval e)
--    in showMaybe (eval e)

showMaybe :: Maybe Integer -> String    
showMaybe (Just v) = show v
showMaybe (Nothing) = "Operação inválida, devido à divisão por zero"
    
