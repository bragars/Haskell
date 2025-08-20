module Interpreter2 where

import AbsLE



eval :: Exp -> Maybe Integer

eval (EAdd exp0 exp) = case (eval exp0) of 
                              Just v1-> case (eval exp) of 
                                               Just v2 -> Just (v1 + v2)
                                               Nothing -> Nothing
                              Nothing -> Nothing
                              
eval (ESub exp0 exp) = case (eval exp0) of 
                              Just v1-> case (eval exp) of 
                                               Just v2 -> Just (v1 - v2)
                                               Nothing -> Nothing
                              Nothing -> Nothing
eval (EMul exp0 exp)  = case (eval exp0) of 
                              Just v1-> case (eval exp) of 
                                               Just v2 -> Just (v1 * v2)
                                               Nothing -> Nothing
                              Nothing -> Nothing
eval (EDiv exp0 exp)  = case (eval exp0) of 
                              Just v1-> case (eval exp) of 
                                               Just v2 -> if (v2 /= 0) 
                                                            then Just (v1 `div` v2 )
                                                            else Nothing
                                               Nothing -> Nothing
                              Nothing -> Nothing
eval (EInt n)  = Just n

{-
eval x = case x of
    EAdd exp0 exp  -> case (eval exp0) of 
                              Just v1-> case (eval exp) of 
                                               Just v2 -> Just (v1 + v2)
                                               Nothing -> Nothing
                              Nothing -> Nothing
                              
    ESub exp0 exp  -> case (eval exp0) of 
                              Just v1-> case (eval exp) of 
                                               Just v2 -> Just (v1 - v2)
                                               Nothing -> Nothing
                              Nothing -> Nothing
    EMul exp0 exp  -> case (eval exp0) of 
                              Just v1-> case (eval exp) of 
                                               Just v2 -> Just (v1 * v2)
                                               Nothing -> Nothing
                              Nothing -> Nothing
    EDiv exp0 exp  -> case (eval exp0) of 
                              Just v1-> case (eval exp) of 
                                               Just v2 -> if (v2 /= 0) 
                                                            then Just (v1 `div` v2 )
                                                            else Nothing
                                               Nothing -> Nothing
                              Nothing -> Nothing
    EInt n  -> Just n
    
-}  