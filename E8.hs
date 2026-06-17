{-
    8) Implemente uma versão ainda mais rápida para gerar a sequência.
-}

module E8 where


fibonacciFastDoubling :: Int -> [Integer]
-- Mapeia a função matemática sobre o intervalo de indices de 0 ate n-1
fibonacciFastDoubling n = map calcularFibFast [0 .. toInteger (n - 1)]


-- Calcula um número isolado de Fibonacci de forma logaritmica
calcularFibFast :: Integer -> Integer
calcularFibFast n = fst (fastDoubling n)
    --  Pega apenas o primeiro elemento do par retornado (F(n))


-- Retorna um par contendo (F(k), F(k+1)) para permitir o cálculo do próximo salto
fastDoubling :: Integer -> (Integer, Integer)
-- Caso base: F(0) = 0 e F(1) = 1
fastDoubling 0 = (0, 1)

-- Caso recursivo: Divide o índice por 2 e calcula as identidades matemáticas
fastDoubling n =
    let (fk, fk1) = fastDoubling (n `div` 2) 
        -- Calcula recursivamente a metade do caminho (F(k) e F(k+1))
        f2k       = fk * (2 * fk1 - fk)      
            -- Aplica a fórmula para o índice par: F(2k)
        f2k1      = fk * fk + fk1 * fk1      
            -- Aplica a fórmula para o índice ímpar: F(2k+1)
    in if n `mod` 2 == 0
        then (f2k, f2k1)                      
            -- Se n for par, retorna (F(2k), F(2k+1))
        else (f2k1, f2k + f2k1)               
            -- Se n for ímpar, avança um passo e retorna (F(2k+1), F(2k+2))


main :: IO ()
main = do
    let testeCurto = fibonacciFastDoubling 10
    putStrLn "Primeiros 10 números:"
    print testeCurto

    let testeLongo = fibonacciFastDoubling 500
    putStrLn "\nGerando os primeiros 500 números de Fibonacci:"
    print (last testeLongo) -- Imprime apenas o último número gerado para não poluir a tela
