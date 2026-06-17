{- 
    Validador de cartão
        Extrair digitos de um Integer;
        Dobrar cada segundo valor a partir da direita;
        Somar os dígitos de cada valor;
        Soma mod 10 == 0, então cartão é válido 
-}

module E1 where -- avisa que é o ponto de partida do programa


-- func geral do validador
validarCartao :: Integer -> Bool
validarCartao numero =
    let listaCartao = extrairDigito numero
        listaCartaoMod = dobrarSegundoDireita listaCartao
        somaDaLista = somarLista listaCartaoMod
    in verificarMod10 somaDaLista


-- func converter char p/ int
digitoParaInt :: Char -> Int
digitoParaInt c = fromEnum c - fromEnum '0'
    -- pega o cod. numerico do caracter c e subtrai do codigo de 0


-- func recebe int e devolve lista de int
extrairDigito :: Integer -> [Int]
extrairDigito n = map digitoParaInt (show (abs n))
    -- abs n                    -> ignora o sinal de menos
    -- show (...)               -> transforma o numero em texto 
    --                              (123 -> ['1','2','3'])
    -- map digitoParaInt        -> transforma cada caractere da 
    --                              lista em numero usando a func digitoParaInt


-- func que gerencia o processo de dobrar cada segundo
dobrarSegundoDireita :: [Int] -> [Int]
dobrarSegundoDireita lista = reverse (dobrarAlternado (reverse lista))
    -- reverse lista            -> inverte a lista
    -- dobrarAlternado          -> aplica a dobra a partir do segundo
    -- reverse (...)            -> inverte a volta para ordem certa


-- func dobrar cada segundo a partir da direita
dobrarAlternado :: [Int] -> [Int]
-- caso 1: >=2 elementos
dobrarAlternado (x : y : resto) = x : (y * 2) : dobrarAlternado resto
    -- mantem x igual
    -- dobra y
    -- chama recusivamente o a func com o resto
-- caso 2: 1 elemento
dobrarAlternado [x] = [x]
    -- retorna sem alterar
-- caso 3: 0 elementos
dobrarAlternado [] = []
    -- retorna vazia


-- func somar lista
somarLista :: [Int] -> Int
somarLista [] = 0
    -- caso lista vazia
somarLista (x : resto) = x + somarLista resto
    -- somar por recursao


verificarMod10 :: Int -> Bool
verificarMod10 somaTotal = (somaTotal `mod` 10) == 0
-- somaTotal `mod` 10 == 0              -> verifica se o resto da divisao por 10 é 0
-- `mod`                                -> crase para inserir funcao entre numeros


-- Declara a assinatura da função principal que interage com o terminal (IO)
main :: IO ()
main = do
    putStrLn "Digite o número do cartão:"
    entrada <- getLine
        -- recebe a entrada com String
    let numeroCartao = read entrada :: Integer
    let resultado = validarCartao numeroCartao

    putStrLn ""
    putStrLn "O cartão é valido?"
    print resultado
