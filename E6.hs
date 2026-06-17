{-
    6) Implemente uma função para criar uma lista com a sequência de Fibonacci. Note que 
    [0..] cria uma lista com os números naturais.
-}

module E6 where

listaFibonacci :: Int -> [Integer]
listaFibonacci n = take n sequenciaFibInfinita


sequenciaFibInfinita :: [Integer]
sequenciaFibInfinita = gerarFibInfinita 0 1


gerarFibInfinita :: Integer -> Integer -> [Integer]
gerarFibInfinita a b = a : gerarFibInfinita b (a + b)


main :: IO ()
main = do
    let teste1 = listaFibonacci 10
    putStrLn "Os primeiros 10 números de Fibonacci:"
    print teste1 -- Deve exibir: 

    let teste2 = listaFibonacci 25
    putStrLn "Os primeiros 25 números de Fibonacci:"
    print teste2

    let teste3 = listaFibonacci 0
    putStrLn "Pedindo 0 elementos da sequência:"
    print teste3