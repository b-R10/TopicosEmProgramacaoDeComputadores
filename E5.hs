{-
    5) Implemente uma função para calcular o i-ésimo número de Fibonacci.
-}

module E5 where

fibonacci :: Int -> Integer
fibonacci i
    | i < 0     = error "o indice n pode ser negativ"
    | otherwise = calcularFib i 0 1


calcularFib :: Int -> Integer -> Integer -> Integer
calcularFib 0 a _ = a

calcularFib contador a b = calcularFib (contador - 1) b (a + b)


main :: IO ()
main = do
    let teste0 = fibonacci 0
    putStrLn "Fibonacci na posição 0:"
    print teste0

    let teste6 = fibonacci 6
    putStrLn "\nFibonacci na posição 6:"
    print teste6

    let teste50 = fibonacci 50
    putStrLn "\nFibonacci na posição 50:"
    print teste50