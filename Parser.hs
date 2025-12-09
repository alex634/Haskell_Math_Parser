module Parser where

data AddSubExpr = AddSubExpr MultDivExpr MultDivExprPrime

data AddSubExprPrime
    = AddSubExprPrime_Add AddSubExpr
    | AddSubExprPrime_Sub AddSubExpr
    | AddSubExprPrime_Epsilon

data MultDivExpr = MultDivExpr ModExpr MultDivExprPrime

data MultDivExprPrime
    = MultDivExprPrime_Mult MultDivExpr
    | MultDivExprPrime_Div MultDivExpr
    | MultDivExprPrime_Epsilon

data ModExpr = ModExpr Number ModExprPrime

data ModExprPrime
    = ModExprPrime_Mod ModExpr
    | ModExprPrime_Epsilon

data Number = Number_Pos PositiveNumber | Number_Neg NegativeNumber

data NegativeNumber = NegativeNumber PositiveNumber

data PositiveNumber
    = PositiveNumber_OPI Digits PositiveNumberPrime 
    | PositiveNumber_OPII Digits

data PositiveNumberPrime
    = PositiveNumber_OPI Digits
    | PositiveNumber_OPII

data Digits = Digits Digit DigitsPrime

data DigitsPrime
    = DigitsPrime_OPI Digits
    | DigitsPrime_OPII

data Digit = Digits Char

parse :: String -> Maybe AddSubExpr
parse input = addSubExpr

addSubExpr :: String -> Maybe AddSubExpr

addSubExprPrime :: String -> Maybe AddSubExprPrime

multDivExpr :: String -> Maybe MultDivExpr

modExpr :: String -> Maybe ModExpr

modExprPrime :: String -> Maybe ModExprPrime

number :: String -> Maybe Number

negativeNumber :: String -> Maybe NegativeNumber

positiveNumber :: String -> Maybe PositiveNumber

positiveNumberPrime :: String -> Maybe PositiveNumberPrime

digits :: String -> Maybe Digits

digitsPrime :: String -> Maybe DigitsPrime

digit :: String -> Maybe Digit
