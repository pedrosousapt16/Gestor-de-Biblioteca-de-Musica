module Funcoes where

import Model

avaliacaoValida :: Maybe Int -> Bool
avaliacaoValida Nothing  = True
avaliacaoValida (Just a) = a >= 1 && a <= 5

validaMusica :: Musica -> Either ErroMusica Musica
validaMusica m
    | duracao m <= 0                      = Left DuracaoInvalida
    | ano m < 1900 || ano m > 2100        = Left AnoInvalido
    | not (avaliacaoValida (avaliacao m)) = Left AvaliacaoInvalida
    | reproducoes m < 0                   = Left ReproducoesInvalidas
    | otherwise                           = Right m

duracaoTotal :: Biblioteca -> Int
duracaoTotal = sum . map duracao

contaMusicas :: Biblioteca -> Int
contaMusicas = length

listaTitulos :: Biblioteca -> [String]
listaTitulos = map titulo

musicaDoGenero :: Genero -> Biblioteca -> Biblioteca
musicaDoGenero g = filter ((== g) . genero)

nMusicaPorArtista :: String -> Biblioteca -> Int
nMusicaPorArtista a = length . filter ((== a) . artista)

titulosDoGenero :: Genero -> Biblioteca -> [String]
titulosDoGenero g = listaTitulos . musicaDoGenero g

procuraId :: Int -> Biblioteca -> Maybe Musica
procuraId _ [] = Nothing
procuraId i (x:xs)
    | i == idMusica x = Just x
    | otherwise       = procuraId i xs

removeId :: Int -> Biblioteca -> Biblioteca
removeId _ [] = []
removeId i (x:xs)
    | i == idMusica x = xs
    | otherwise       = x : removeId i xs

adicionaMusica :: Musica -> Biblioteca -> Either ErroMusica Biblioteca
adicionaMusica m lib = case validaMusica m of
    Left erro -> Left erro
    Right ok  -> case procuraId (idMusica ok) lib of
        Just _  -> Left (IdRepetido (idMusica ok))
        Nothing -> Right (ok : lib)

removeMusica :: Int -> Biblioteca -> Either ErroMusica Biblioteca
removeMusica i lib = case procuraId i lib of
    Nothing -> Left (MusicaNaoEncontrada i)
    Just _  -> Right (removeId i lib)

mostrarAvalia :: Musica -> String
mostrarAvalia m = case avaliacao m of
    Nothing -> "Nao tem avaliacao"
    Just i  -> "Tem " ++ show i ++ "/5"

formatoDuracao :: Musica -> String
formatoDuracao m
    | seg < 10  = show mins ++ ":0" ++ show seg
    | otherwise = show mins ++ ":" ++ show seg
  where
    seg  = duracao m `mod` 60
    mins = duracao m `div` 60

filtraPor :: (Musica -> Bool) -> Biblioteca -> Biblioteca
filtraPor = filter

doGenero :: Genero -> Musica -> Bool
doGenero g = (== g) . genero

doArtista :: String -> Musica -> Bool
doArtista a = (== a) . artista

entreAnos :: Int -> Int -> Musica -> Bool
entreAnos de ate m = ano m >= de && ano m <= ate

avaliacaoMinima :: Int -> Musica -> Bool
avaliacaoMinima n m = case avaliacao m of
    Nothing -> False
    Just a  -> a >= n

ambos :: (a -> Bool) -> (a -> Bool) -> a -> Bool
ambos p q x = p x && q x

nenhum :: (a -> Bool) -> a -> Bool
nenhum p = not . p

totalReproducoes :: Biblioteca -> Int
totalReproducoes = foldr (\m acc -> reproducoes m + acc) 0

reproducoesDoGenero :: Genero -> Biblioteca -> Int
reproducoesDoGenero g = totalReproducoes . musicaDoGenero g

maisOuvida :: Biblioteca -> Maybe Musica
maisOuvida []     = Nothing
maisOuvida (x:xs) = Just (foldr melhor x xs)
  where
    melhor m acc
        | reproducoes m > reproducoes acc = m
        | otherwise                       = acc

mediaAvaliacoes :: Biblioteca -> Maybe Double
mediaAvaliacoes lib
    | n == 0    = Nothing
    | otherwise = Just (fromIntegral total / fromIntegral n)
  where
    (total, n) = foldr passo (0, 0 :: Int) lib
    passo m (t, c) = case avaliacao m of
        Nothing -> (t, c)
        Just a  -> (t + a, c + 1)

ordenaPor :: (a -> a -> Bool) -> [a] -> [a]
ordenaPor antes = foldr insere []
  where
    insere x [] = [x]
    insere x (y:ys)
        | antes x y = x : y : ys
        | otherwise = y : insere x ys

topN :: Int -> Biblioteca -> Biblioteca
topN n = take n . ordenaPor (\a b -> reproducoes a >= reproducoes b)

rankingTexto :: Biblioteca -> [String]
rankingTexto = zipWith linha [1 :: Int ..]
  where
    linha i m = show i ++ ". " ++ titulo m ++ " (" ++ show (reproducoes m) ++ ")"

artistaComMaisMusicas :: Biblioteca -> Maybe String
artistaComMaisMusicas lib = case contagens of
    []     -> Nothing
    (c:cs) -> Just (fst (foldr melhor c cs))
  where
    contagens = map (\m -> (artista m, nMusicaPorArtista (artista m) lib)) lib
    melhor p acc
        | snd p > snd acc = p
        | otherwise       = acc

criaPlaylist :: String -> (Musica -> Bool) -> Biblioteca -> Playlist
criaPlaylist nome criterio lib = Playlist nome (filter criterio lib)

adicionaMusicaPlaylist :: Musica -> Playlist -> Either ErroMusica Playlist
adicionaMusicaPlaylist m (Playlist nome lista) =
    case adicionaMusica m lista of
        Left erro  -> Left erro
        Right nova -> Right (Playlist nome nova)

removeMusicaPlaylist :: Int -> Playlist -> Either ErroMusica Playlist
removeMusicaPlaylist i (Playlist nome lista) =
    case removeMusica i lista of
        Left erro  -> Left erro
        Right nova -> Right (Playlist nome nova)

duracaoPlaylist :: Playlist -> Int
duracaoPlaylist = duracaoTotal . listaDeMusicas

contaMusicasDePlaylist :: Playlist -> Int
contaMusicasDePlaylist = contaMusicas . listaDeMusicas

mediaAvaliacoesPlaylist :: Playlist -> Maybe Double
mediaAvaliacoesPlaylist = mediaAvaliacoes . listaDeMusicas