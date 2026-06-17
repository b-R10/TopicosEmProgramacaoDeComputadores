{-
    2) Escreva uma função skips que a partir de uma lista retorna cada i-ésimo elemento, 
    ou seja, o primeiro valor é a entrada, o segundo é cada outro elemento (segundo, 
    quarto, sexto, ...) e assim por diante:

    skips :: [a] -> [[a]]
    skips “ABCD” == [“ABCD”, “BD”, “C”, “D”]
    skips “hello!” == [“hello!”, “el!”, “l!”, “l”, “o”, “!”]
    skips [] == []
-}

module E2 where


skips :: [a] -> [[a]]
-- caso vazia
skips [] = []
-- caso geral
skips lista = gerarSkips 1 lista


-- Controla qual o tamanho do salto atual
gerarSkips :: Int -> [a] -> [[a]]
gerarSkips salto lista =
    let resultadoSublista = saltarElementos salto salto lista
        -- Chama a função manual de saltar elementos
    in if null resultadoSublista
        then [] 
            -- Se a sublista veio vazia, significa que o salto passou do tamanho da lista. Paramos aqui!
        else resultadoSublista : gerarSkips (salto + 1) lista
            -- Caso contrário, guarda a sublista atual e chama recursivamente aumentando o tamanho do salto (+1)


-- Passa pela lista coletando apenas os i-ésimos elementos
-- Ela usa um 'contador' que vai diminuindo. Quando chega em 1, nós pegamos o elemento!
saltarElementos :: Int -> Int -> [a] -> [a]
saltarElementos _ _ [] = []

saltarElementos salto 1 (x : resto) = x : saltarElementos salto salto resto
    --  Caso o contador chegou em 1:
        -- Pegamos o elemento atual 'x' (Usando o operador :)
        -- Reiniciamos o contador com o valor do 'salto' original
        -- Continuamos processando o resto da lista

saltarElementos salto contador (x : resto) = saltarElementos salto (contador - 1) resto
    --  Caso o contador ainda não seja 1:
        -- Ignoramos o elemento atual 'x' (Não colocamos ele no resultado)
        -- Diminuímos o contador em 1 (contador - 1)
        -- Continuamos caminhando pelo resto da lista

    

main :: IO ()
main = do
    entrada <- getLine
    putStrLn "Resultado do skips:"
    print entrada
