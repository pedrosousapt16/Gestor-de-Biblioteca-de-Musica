# Gestor de Biblioteca de Música

## 1. Descrição do Projeto

O Gestor de Biblioteca de Música é um projeto desenvolvido em Haskell no âmbito da unidade curricular de Programação Funcional.

O projeto permite modelar e gerir uma biblioteca musical, constituída por músicas, artistas, géneros musicais e playlists.

Através de funções funcionais, é possível adicionar e remover músicas, pesquisar informação, aplicar filtros, criar playlists e calcular estatísticas.

O desenvolvimento encontra-se na **Fase 2 — Lógica Funcional e Transformação de Dados**, com especial atenção às funções de ordem superior, transformação de coleções, composição funcional e tratamento de erros.

## 2. Estrutura do Projeto

```text
Gestor-de-Biblioteca-de-Musica/
│
├── README.md
│
├── source/
│   ├── Model.hs
│   ├── Funcoes.hs
│   └── Dados.hs
│
└── test/
    └── Testes.hs
```

### Organização dos ficheiros

**Model.hs**

Contém a modelação dos dados do projeto, incluindo os tipos algébricos, records e tipos utilizados no tratamento de erros.

**Funcoes.hs**

Contém a lógica funcional da aplicação. Implementa as funções de gestão da biblioteca, pesquisa, filtragem, validação, estatísticas e gestão de playlists.

**Dados.hs**

Contém os dados utilizados para demonstrar e experimentar as funcionalidades, incluindo músicas, biblioteca geral e playlists.

**Testes.hs**

Contém os testes automáticos das funções implementadas, verificando situações normais, casos limite e situações de erro.

## 3. Modelo de Dados

O projeto utiliza os seguintes tipos:

### Genero

Tipo algébrico que representa os géneros musicais disponíveis:

- Rap
- Pop
- Eletronica
- RB
- Country
- Rock
- Classica
- HipHop
- Jazz
- Outro String

O construtor `Outro String` permite representar géneros musicais que não estão definidos na lista inicial.

### Musica

Record que representa uma música através dos seguintes campos:

| Campo | Tipo | Descrição |
|---|---|---|
| idMusica | Int | Identificador da música |
| titulo | String | Título |
| artista | String | Nome do artista |
| album | String | Nome do álbum |
| genero | Genero | Género musical |
| duracao | Int | Duração em segundos |
| ano | Int | Ano de lançamento |
| avaliacao | Maybe Int | Avaliação entre 1 e 5, ou Nothing |
| reproducoes | Int | Número de reproduções |

### Biblioteca

Sinónimo de uma lista de músicas:

```haskell
type Biblioteca = [Musica]
```

### Playlist

Record que representa uma playlist, constituída por um nome e uma lista de músicas.

### ErroMusica

Tipo algébrico utilizado para representar os erros possíveis:

- DuracaoInvalida
- AnoInvalido
- AvaliacaoInvalida
- ReproducoesInvalidas
- IdRepetido Int
- MusicaNaoEncontrada Int

## 4. Funcionalidades Implementadas

### 4.1 Gestão de músicas

- Adicionar músicas à biblioteca.
- Remover músicas através do identificador.
- Procurar músicas pelo identificador.
- Validar os dados de uma música.
- Verificar a existência de identificadores repetidos.
- Impedir a adição de músicas com dados inválidos.

As operações de adição e remoção devolvem uma nova biblioteca, sem modificar a lista original.

### 4.2 Pesquisa e filtragem

- Pesquisar músicas pelo identificador.
- Filtrar músicas por género.
- Filtrar músicas por artista.
- Filtrar músicas por intervalo de anos.
- Filtrar músicas através de uma avaliação mínima.
- Combinar diferentes critérios de filtragem.
- Obter os títulos das músicas de determinado género.

### 4.3 Estatísticas e análise

- Calcular a duração total da biblioteca.
- Contar o número de músicas.
- Calcular o total de reproduções.
- Calcular as reproduções por género.
- Identificar a música mais ouvida.
- Calcular a média das avaliações.
- Criar rankings de músicas.
- Identificar o artista com mais músicas.

### 4.4 Gestão de playlists

- Criar playlists através de critérios de filtragem.
- Adicionar músicas a playlists.
- Remover músicas de playlists.
- Calcular a duração total de uma playlist.
- Contar as músicas de uma playlist.
- Calcular a média das avaliações de uma playlist.

## 5. Conceitos de Programação Funcional

O projeto aplica os seguintes conceitos:

**Funções puras:** as operações sobre a biblioteca recebem dados e devolvem resultados sem modificar os dados originais.

**Recursão:** utilizada, por exemplo, na pesquisa e remoção de músicas.

**Pattern matching:** utilizado para distinguir diferentes situações, como bibliotecas vazias, músicas encontradas e resultados opcionais.

**Funções de ordem superior (HOF):** funções que recebem outras funções como argumentos, permitindo criar operações flexíveis sobre coleções.

**map:** utilizado para transformar elementos de uma lista, por exemplo, obter os títulos das músicas.

**filter:** utilizado para selecionar músicas de acordo com determinados critérios.

**foldr:** utilizado para acumular resultados, como o total de reproduções e o cálculo das médias.

**Composição funcional:** utilizada para combinar funções através do operador `(.)`.

**Maybe:** utilizado para representar resultados que podem não existir, como uma pesquisa sem resultados ou uma música sem avaliação.

**Either:** utilizado para representar operações que podem terminar com sucesso ou com um erro.

## 6. Como Executar o Projeto no GHCi

Toda a utilização do projeto é feita através do GHCi, sem necessidade de criar um executável.

### 6.1 Requisitos

É necessário ter o GHC e o GHCi instalados.

Para confirmar a instalação, abrir o terminal e executar:

```bash
ghc --version
```

```bash
ghci --version
```

### 6.2 Abrir o projeto

Abrir o terminal na pasta principal do projeto, onde se encontram as pastas `source` e `test`.

Executar:

```bash
ghci -isource source/Dados.hs
```

Este comando inicia o GHCi e carrega o módulo `Dados.hs`.

O módulo `Dados.hs` importa automaticamente:

- Model.hs
- Funcoes.hs

Assim, ficam disponíveis os tipos, as funções e os dados de demonstração do projeto.

Depois de carregar os módulos, é possível utilizar diretamente as funções na consola do GHCi.

### 6.3 Consultar os módulos e as funções

Para consultar os módulos carregados:

```haskell
:show modules
```

Para consultar as funções existentes no módulo Funcoes:

```haskell
:browse Funcoes
```

Para consultar o tipo de uma função:

```haskell
:type duracaoTotal
```

Para obter informação sobre um tipo de dados:

```haskell
:info Musica
```

### 6.4 Consultar os dados disponíveis

A biblioteca geral contém sete músicas.

Para visualizar a biblioteca:

```haskell
bibliotecaGeral
```

Para consultar uma música individual:

```haskell
m1
```

Para consultar as playlists:

```haskell
favoritas
vazia
```

## 7. Como Utilizar as Funcionalidades

Os exemplos seguintes podem ser introduzidos diretamente no GHCi, depois de carregar o projeto.

### 7.1 Gestão e consulta da biblioteca

Consultar o número de músicas:

```haskell
contaMusicas bibliotecaGeral
```

Resultado:

```haskell
7
```

Calcular a duração total da biblioteca:

```haskell
duracaoTotal bibliotecaGeral
```

Resultado:

```haskell
1530
```

O resultado corresponde à duração total em segundos.

Obter todos os títulos:

```haskell
listaTitulos bibliotecaGeral
```

Procurar uma música pelo identificador:

```haskell
procuraId 3 bibliotecaGeral
```

Pesquisar um identificador inexistente:

```haskell
procuraId 99 bibliotecaGeral
```

Neste último caso, o resultado é `Nothing`.

### 7.2 Pesquisa e filtragem

Pesquisar músicas por género:

```haskell
musicaDoGenero HipHop bibliotecaGeral
```

Obter os títulos de determinado género:

```haskell
titulosDoGenero Rock bibliotecaGeral
```

Contar as músicas de um artista:

```haskell
nMusicaPorArtista "Drake" bibliotecaGeral
```

Resultado:

```haskell
2
```

Filtrar por artista:

```haskell
filtraPor (doArtista "Drake") bibliotecaGeral
```

Filtrar por intervalo de anos:

```haskell
filtraPor (entreAnos 2018 2021) bibliotecaGeral
```

Combinar dois critérios, procurando músicas HipHop entre 2018 e 2021:

```haskell
filtraPor
    (ambos (doGenero HipHop) (entreAnos 2018 2021))
    bibliotecaGeral
```

Excluir as músicas de determinado género:

```haskell
filtraPor (nenhum (doGenero HipHop)) bibliotecaGeral
```

### 7.3 Validação e tratamento de erros

Verificar se uma avaliação é válida:

```haskell
avaliacaoValida (Just 4)
```

Verificar uma música:

```haskell
validaMusica m1
```

Testar uma música com duração inválida:

```haskell
validaMusica (m1 { duracao = 0 })
```

Neste caso, o resultado é:

```haskell
Left DuracaoInvalida
```

Adicionar uma música:

```haskell
adicionaMusica m1 bibliotecaGeral
```

Como o identificador já existe, a operação devolve um erro de identificador repetido.

Remover uma música:

```haskell
removeMusica 1 bibliotecaGeral
```

Tentar remover uma música inexistente:

```haskell
removeMusica 99 bibliotecaGeral
```

Estas operações utilizam `Either ErroMusica` para representar o sucesso ou o erro.

### 7.4 Estatísticas e rankings

Calcular o total de reproduções:

```haskell
totalReproducoes bibliotecaGeral
```

Resultado:

```haskell
3188
```

Calcular as reproduções de um género:

```haskell
reproducoesDoGenero HipHop bibliotecaGeral
```

Identificar a música mais ouvida:

```haskell
maisOuvida bibliotecaGeral
```

Calcular a média das avaliações:

```haskell
mediaAvaliacoes bibliotecaGeral
```

Resultado:

```haskell
Just 4.5
```

Obter as três músicas mais ouvidas:

```haskell
topN 3 bibliotecaGeral
```

Consultar os títulos desse ranking:

```haskell
map titulo (topN 3 bibliotecaGeral)
```

Obter o ranking em formato de texto:

```haskell
rankingTexto (topN 3 bibliotecaGeral)
```

Identificar o artista com mais músicas:

```haskell
artistaComMaisMusicas bibliotecaGeral
```

### 7.5 Playlists

Consultar a quantidade de músicas de uma playlist:

```haskell
contaMusicasDePlaylist favoritas
```

Calcular a duração total:

```haskell
duracaoPlaylist favoritas
```

Calcular a média das avaliações:

```haskell
mediaAvaliacoesPlaylist favoritas
```

Criar uma playlist com músicas de Rock:

```haskell
criaPlaylist "Rock" (doGenero Rock) bibliotecaGeral
```

Adicionar uma música:

```haskell
adicionaMusicaPlaylist m2 favoritas
```

Remover uma música:

```haskell
removeMusicaPlaylist 4 favoritas
```

### 7.6 Formatação de informação

Mostrar a avaliação de uma música:

```haskell
mostrarAvalia m1
```

Resultado:

```haskell
"Tem 5/5"
```

Consultar uma música sem avaliação:

```haskell
mostrarAvalia m7
```

Resultado:

```haskell
"Nao tem avaliacao"
```

Converter a duração para o formato minutos:segundos:

```haskell
formatoDuracao m1
```

Resultado:

```haskell
"4:51"
```

## 8. Referência das Funções Implementadas

| Função | Finalidade |
|---|---|
| avaliacaoValida | Verifica se uma avaliação é válida |
| validaMusica | Valida os dados de uma música |
| duracaoTotal | Calcula a duração total |
| contaMusicas | Conta as músicas |
| listaTitulos | Obtém os títulos |
| musicaDoGenero | Filtra músicas por género |
| nMusicaPorArtista | Conta as músicas de um artista |
| titulosDoGenero | Obtém os títulos de um género |
| procuraId | Pesquisa uma música pelo identificador |
| removeId | Remove uma música pelo identificador |
| adicionaMusica | Adiciona uma música à biblioteca |
| removeMusica | Remove uma música da biblioteca |
| mostrarAvalia | Apresenta a avaliação de uma música |
| formatoDuracao | Formata a duração de uma música |
| filtraPor | Aplica um critério de filtragem |
| doGenero | Verifica o género de uma música |
| doArtista | Verifica o artista de uma música |
| entreAnos | Verifica se uma música pertence a um intervalo de anos |
| avaliacaoMinima | Verifica uma avaliação mínima |
| ambos | Combina dois critérios |
| nenhum | Inverte um critério |
| totalReproducoes | Calcula todas as reproduções |
| reproducoesDoGenero | Calcula as reproduções por género |
| maisOuvida | Identifica a música mais ouvida |
| mediaAvaliacoes | Calcula a média das avaliações |
| ordenaPor | Ordena uma lista segundo um critério |
| topN | Obtém as N músicas mais ouvidas |
| rankingTexto | Cria uma representação textual do ranking |
| artistaComMaisMusicas | Identifica o artista com mais músicas |
| criaPlaylist | Cria uma playlist através de um critério |
| adicionaMusicaPlaylist | Adiciona uma música a uma playlist |
| removeMusicaPlaylist | Remove uma música de uma playlist |
| duracaoPlaylist | Calcula a duração de uma playlist |
| contaMusicasDePlaylist | Conta as músicas de uma playlist |
| mediaAvaliacoesPlaylist | Calcula a média das avaliações de uma playlist |

## 9. Como Executar os Testes Exclusivamente no GHCi

O projeto contém uma suite de testes no ficheiro `test/Testes.hs`, com 76 casos de teste.

Estes testes verificam o funcionamento das funções, incluindo situações normais, bibliotecas vazias, playlists vazias, pesquisas sem resultados, validações e operações inválidas.

### 9.1 Pré-requisito para a execução

Na versão atual do projeto, existe uma inconsistência que impede a compilação dos testes.

O ficheiro `Testes.hs` utiliza a variável:

```haskell
bibliotecaVazia
```

Contudo, no ficheiro `Dados.hs` apenas está definida:

```haskell
vazia :: Playlist
vazia = Playlist "Vazia" []
```

Estas duas variáveis não são equivalentes, porque uma biblioteca é uma lista de músicas e `vazia` é uma playlist.

Para permitir a execução dos testes sem modificar os testes existentes, é necessário acrescentar ao ficheiro `source/Dados.hs` a seguinte definição:

```haskell
bibliotecaVazia :: Biblioteca
bibliotecaVazia = []
```

Esta definição representa uma biblioteca sem músicas.

**Enquanto esta inconsistência não for resolvida, a suite de testes não compila.**

### 9.2 Iniciar os testes no GHCi

Depois de resolver a definição anterior, abrir o terminal na pasta principal do projeto e executar:

```bash
ghci -isource -itest test/Testes.hs
```

Este comando carrega o módulo de testes e os módulos necessários à sua execução.

### 9.3 Executar todos os testes

Depois de entrar no GHCi, escrever:

```haskell
:main
```

Este comando executa a função `main` definida em `Testes.hs`.

Os resultados são apresentados individualmente:

- `OK` — teste aprovado.
- `FALHA` — teste não aprovado.

No final, é apresentada a quantidade de testes aprovados, por exemplo:

```text
76/76 testes passaram
```

Este é o resultado esperado caso todos os testes sejam aprovados.

### 9.4 Repetir os testes

Depois de alterar algum ficheiro Haskell, é possível recarregar os módulos:

```haskell
:reload
```

E voltar a executar:

```haskell
:main
```

### 9.5 Terminar a execução

Para sair do GHCi:

```haskell
:quit
```

**Nota:** tanto a utilização das funcionalidades como a execução dos testes são realizadas através do GHCi. Não é necessário gerar um ficheiro executável.

## 10. Estado do Desenvolvimento

O projeto encontra-se na **Fase 2 — Lógica Funcional e Transformação de Dados**.

Nesta fase, o desenvolvimento centra-se na implementação da maioria da lógica de domínio, na utilização de funções de ordem superior, em pipelines de transformação de dados, na composição funcional e no tratamento explícito de resultados opcionais ou inválidos.

O projeto já apresenta:

- Modelação de dados através de tipos algébricos e records.
- Implementação de funções puras.
- Utilização de recursão e pattern matching.
- Utilização de `map`, `filter` e `foldr`.
- Composição funcional.
- Utilização de `Maybe` e `Either`.
- Operações de gestão, pesquisa e filtragem.
- Estatísticas e rankings.
- Operações sobre playlists.
- Uma suite de testes para verificar as funcionalidades.

A prioridade nesta fase é garantir que a lógica funcional está correta, que os casos limite são tratados e que os testes permitem demonstrar o funcionamento das operações implementadas.

## 11. Elementos do Grupo

- Pedro Sousa
- Afonso Freitas
- Miguel Ferreira