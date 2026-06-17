{-
    4) Implemente uma função xor, que aplica o operador lógico xor em uma lista de Bool.
-}

module E4 where

xor :: [Bool] -> Bool
xor = foldr (/=) False

main :: IO ()
main = do
    let teste1 = xor [False, True, False]
    putStrLn "Resultado:"
    print teste1

    let teste2 = xor [False, True, False, True]
    putStrLn "Resultado:"
    print teste2

    let teste3 = xor []
    putStrLn "Resultado:"
    print teste3
