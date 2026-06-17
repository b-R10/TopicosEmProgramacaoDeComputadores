{- 
    3) Escreva uma função localMaxima que encontra os elementos que não possuem vizinhos 
    (antecessor e sucessor) maiores que ele. Observe que o primeiro e o último elementos 
    não podem ser máximos:

    localMaxima :: [a] -> [a]
    localMaxima [2, 9, 5, 6, 1] == [9, 6]
    localMaxima [2, 3, 4, 1, 5] == [4]
    localMaxima [1, 2, 3, 4, 5] == []
-}

module E3 where


-- 'Ord a =>' é obrigatório para avisar ao Haskell que os elementos podem ser comparados usando '>'
localMaxima :: Ord a => [a] -> [a]

-- Caso 1: Se a lista tem pelo menos 3 elementos consecutivos (anterior, atual, proximo)
localMaxima (anterior : atual : proximo : resto) =
    if atual > anterior && atual > proximo
    then atual : localMaxima (atual : proximo : resto)
    else localMaxima (atual : proximo : resto)


-- Caso 2: Se a lista tiver menos de 3 elementos
localMaxima _ = []



main :: IO ()
main = do
    let teste1 = localMaxima [2,9,5,6,1]
    putStrLn "resultado:"
    print teste1

    let teste2 = localMaxima [2, 3, 4, 1, 5]
    putStrLn "Resultado:"
    print teste2

    let teste3 = localMaxima [1, 2, 3, 4, 5]
    putStrLn "Resultado:"
    print teste3