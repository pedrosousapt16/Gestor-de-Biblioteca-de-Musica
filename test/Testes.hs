module Main (main) where

import Dados
import Funcoes
import Model

ids :: Biblioteca -> [Int]
ids = map idMusica

novaMusica :: Musica
novaMusica = Musica 8 "Teste" "Artista" "Album" Pop 180 2020 (Just 3) 0

testes :: [(String, Bool)]
testes =
    [ ("duracaoTotal normal", duracaoTotal bibliotecaGeral == 1530)
    , ("duracaoTotal vazia", duracaoTotal bibliotecaVazia == 0)
    , ("contaMusicas normal", contaMusicas bibliotecaGeral == 7)
    , ("contaMusicas vazia", contaMusicas bibliotecaVazia == 0)
    , ("listaTitulos normal", take 2 (listaTitulos bibliotecaGeral) == ["Fantastic Life", "Hot Wind Blows"])
    , ("listaTitulos vazia", listaTitulos bibliotecaVazia == [])
    , ("musicaDoGenero HipHop", ids (musicaDoGenero HipHop bibliotecaGeral) == [2, 4, 5, 6])
    , ("musicaDoGenero Outro", ids (musicaDoGenero (Outro "Ambiente") bibliotecaGeral) == [7])
    , ("musicaDoGenero sem resultados", musicaDoGenero Jazz bibliotecaGeral == [])
    , ("nMusicaPorArtista dois", nMusicaPorArtista "Drake" bibliotecaGeral == 2)
    , ("nMusicaPorArtista um", nMusicaPorArtista "Clarion" bibliotecaGeral == 1)
    , ("nMusicaPorArtista zero", nMusicaPorArtista "Ninguem" bibliotecaGeral == 0)
    , ("titulosDoGenero Rock", titulosDoGenero Rock bibliotecaGeral == ["Blue Fairy"])
    , ("procuraId existente", procuraId 3 bibliotecaGeral == Just m3)
    , ("procuraId inexistente", procuraId 99 bibliotecaGeral == Nothing)
    , ("procuraId biblioteca vazia", procuraId 1 bibliotecaVazia == Nothing)
    , ("mostrarAvalia com nota", mostrarAvalia m1 == "Tem 5/5")
    , ("mostrarAvalia sem nota", mostrarAvalia m7 == "Nao tem avaliacao")
    , ("formatoDuracao normal", formatoDuracao m1 == "4:51")
    , ("formatoDuracao segundos < 10", formatoDuracao (m1 { duracao = 125 }) == "2:05")

    , ("validaMusica valida", validaMusica m1 == Right m1)
    , ("validaMusica avaliacao 1", validaMusica (m1 { avaliacao = Just 1 }) == Right (m1 { avaliacao = Just 1 }))
    , ("validaMusica avaliacao 5", validaMusica m1 == Right m1)
    , ("validaMusica sem avaliacao", validaMusica m7 == Right m7)
    , ("validaMusica duracao zero", validaMusica (m1 { duracao = 0 }) == Left DuracaoInvalida)
    , ("validaMusica duracao negativa", validaMusica (m1 { duracao = -5 }) == Left DuracaoInvalida)
    , ("validaMusica ano invalido", validaMusica (m1 { ano = 1800 }) == Left AnoInvalido)
    , ("validaMusica avaliacao 6", validaMusica (m1 { avaliacao = Just 6 }) == Left AvaliacaoInvalida)
    , ("validaMusica avaliacao 0", validaMusica (m1 { avaliacao = Just 0 }) == Left AvaliacaoInvalida)
    , ("validaMusica reproducoes negativas", validaMusica (m1 { reproducoes = -1 }) == Left ReproducoesInvalidas)

    , ("adicionaMusica normal", adicionaMusica novaMusica bibliotecaGeral == Right (novaMusica : bibliotecaGeral))
    , ("adicionaMusica a vazia", adicionaMusica novaMusica bibliotecaVazia == Right [novaMusica])
    , ("adicionaMusica id repetido", adicionaMusica m1 bibliotecaGeral == Left (IdRepetido 1))
    , ("adicionaMusica invalida", adicionaMusica (novaMusica { duracao = 0 }) bibliotecaGeral == Left DuracaoInvalida)
    , ("removeMusica normal", fmap ids (removeMusica 1 bibliotecaGeral) == Right [2, 3, 4, 5, 6, 7])
    , ("removeMusica ultimo", fmap ids (removeMusica 7 bibliotecaGeral) == Right [1, 2, 3, 4, 5, 6])
    , ("removeMusica inexistente", removeMusica 99 bibliotecaGeral == Left (MusicaNaoEncontrada 99))
    , ("removeMusica biblioteca vazia", removeMusica 1 bibliotecaVazia == Left (MusicaNaoEncontrada 1))

    , ("filtraPor doGenero", ids (filtraPor (doGenero Rock) bibliotecaGeral) == [3])
    , ("filtraPor doArtista", ids (filtraPor (doArtista "Drake") bibliotecaGeral) == [4, 6])
    , ("filtraPor entreAnos", ids (filtraPor (entreAnos 2018 2018) bibliotecaGeral) == [1, 4, 6])
    , ("filtraPor avaliacaoMinima ignora Nothing", ids (filtraPor (avaliacaoMinima 5) bibliotecaGeral) == [1, 3, 5])
    , ("filtraPor ambos", ids (filtraPor (ambos (doGenero HipHop) (entreAnos 2018 2018)) bibliotecaGeral) == [4, 6])
    , ("filtraPor nenhum", ids (filtraPor (nenhum (doGenero HipHop)) bibliotecaGeral) == [1, 3, 7])
    , ("filtraPor sem resultados", filtraPor (entreAnos 1900 1950) bibliotecaGeral == [])
    , ("filtraPor biblioteca vazia", filtraPor (doGenero Rock) bibliotecaVazia == [])

    , ("totalReproducoes normal", totalReproducoes bibliotecaGeral == 3188)
    , ("totalReproducoes vazia", totalReproducoes bibliotecaVazia == 0)
    , ("reproducoesDoGenero HipHop", reproducoesDoGenero HipHop bibliotecaGeral == 1980)
    , ("maisOuvida normal", maisOuvida bibliotecaGeral == Just m1)
    , ("maisOuvida uma musica", maisOuvida [m3] == Just m3)
    , ("maisOuvida vazia", maisOuvida bibliotecaVazia == Nothing)
    , ("mediaAvaliacoes normal", mediaAvaliacoes bibliotecaGeral == Just 4.5)
    , ("mediaAvaliacoes ignora Nothing", mediaAvaliacoes [m1, m2, m7] == Just 4.5)
    , ("mediaAvaliacoes so Nothing", mediaAvaliacoes [m7] == Nothing)
    , ("mediaAvaliacoes vazia", mediaAvaliacoes bibliotecaVazia == Nothing)
    , ("topN 3", ids (topN 3 bibliotecaGeral) == [1, 4, 6])
    , ("topN 0", topN 0 bibliotecaGeral == [])
    , ("topN maior que a lista", length (topN 100 bibliotecaGeral) == 7)
    , ("topN biblioteca vazia", topN 3 bibliotecaVazia == [])
    , ("rankingTexto normal", rankingTexto [m1, m4] == ["1. Fantastic Life (908)", "2. God's Plan (720)"])
    , ("rankingTexto vazia", rankingTexto bibliotecaVazia == [])
    , ("artistaComMaisMusicas normal", artistaComMaisMusicas bibliotecaGeral == Just "Drake")
    , ("artistaComMaisMusicas vazia", artistaComMaisMusicas bibliotecaVazia == Nothing)

    , ("duracaoPlaylist normal", duracaoPlaylist favoritas == 490)
    , ("duracaoPlaylist vazia", duracaoPlaylist vazia == 0)
    , ("contaMusicasDePlaylist normal", contaMusicasDePlaylist favoritas == 2)
    , ("contaMusicasDePlaylist vazia", contaMusicasDePlaylist vazia == 0)
    , ("mediaAvaliacoesPlaylist normal", mediaAvaliacoesPlaylist favoritas == Just 4.5)
    , ("mediaAvaliacoesPlaylist vazia", mediaAvaliacoesPlaylist vazia == Nothing)
    , ("criaPlaylist com criterio", criaPlaylist "Rock" (doGenero Rock) bibliotecaGeral == Playlist "Rock" [m3])
    , ("criaPlaylist sem resultados", criaPlaylist "Jazz" (doGenero Jazz) bibliotecaGeral == Playlist "Jazz" [])
    , ("adicionaMusicaPlaylist normal", fmap contaMusicasDePlaylist (adicionaMusicaPlaylist m2 favoritas) == Right 3)
    , ("adicionaMusicaPlaylist a vazia", fmap contaMusicasDePlaylist (adicionaMusicaPlaylist m2 vazia) == Right 1)
    , ("adicionaMusicaPlaylist id repetido", adicionaMusicaPlaylist m1 favoritas == Left (IdRepetido 1))
    , ("removeMusicaPlaylist normal", removeMusicaPlaylist 4 favoritas == Right (Playlist "Favoritas" [m1]))
    , ("removeMusicaPlaylist inexistente", removeMusicaPlaylist 9 favoritas == Left (MusicaNaoEncontrada 9))
    ]

corre :: (String, Bool) -> IO Bool
corre (nome, ok) = do
    putStrLn ((if ok then "OK     " else "FALHA  ") ++ nome)
    return ok

main :: IO ()
main = do
    resultados <- mapM corre testes
    let falhas = length (filter not resultados)
    putStrLn ""
    putStrLn (show (length resultados - falhas) ++ "/" ++ show (length resultados) ++ " testes passaram")