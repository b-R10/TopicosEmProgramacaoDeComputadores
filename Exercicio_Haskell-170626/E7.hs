{-
    7) Implemente uma versão mais rápida, utilizando programação dinâmica, para gerar a 
    sequência de Fibonacci.
-}

module E7 where


fibonacciDinamica :: Int -> [Integer]
fibonacciDinamica n = take n tabelaFibonacci

tabelaFibonacci :: [Integer]
tabelaFibonacci = 0 : 1 : zipWith (+) tabelaFibonacci (drop 1 tabelaFibonacci)
-- Programação Dinâmica:
    -- 'tabelaFibonacci' é a lista completa: 
    -- 'drop 1 tabelaFibonacci' é a lista sem o primeiro item: 
    -- 'zipWith (+)' caminha pelas duas listas ao mesmo tempo, somando os elementos correspondentes:
        -- Primeira soma:  0 + 1 = 1 -> A lista agora é 
        -- Segunda soma:   1 + 1 = 2 -> A lista agora é 
        -- Terceira soma:  1 + 2 = 3 -> A lista agora é 
    -- Os valores antigos nunca são recalculados do zero, eles são apenas "puxados" da memória

main :: IO ()
main = do
    let teste1 = fibonacciDinamica 15
    putStrLn "Os primeiros 15 números de Fibonacci (Programação Dinâmica):"
    print teste1


    let teste2 = fibonacciDinamica 100
    putStrLn "\nOs primeiros 100 números de Fibonacci (Programação Dinâmica):"
    print teste2