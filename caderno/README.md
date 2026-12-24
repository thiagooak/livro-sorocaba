# Caderno de leituras 2027

Caderninho A5 para os membros do Clube do Livro Desconectado anotarem o que
acharam dos livros do ano — e dos outros também. É um bullet journal guiado:
uma dupla de páginas para cada livro do clube (perguntas + espaço livre
pontilhado para escrever ou desenhar), duplas para leituras fora do clube,
páginas livres e um fechamento de fim de ano. Dezembro é livre: sem encontro,
sem livro obrigatório.

O visual segue o do site: branco, serifada, preto e destaques em azul
sublinhado como os links. A única outra cor é a linha vermelha da costura.

## Gerar os PDFs

Instale o [Typst](https://typst.app) (no macOS: `brew install typst`) e, nesta
pasta:

```sh
# ordem de leitura, uma página A5 por vez (para ler na tela)
typst compile caderno.typ caderno-leitura.pdf

# imposto para imprimir e costurar: duas páginas A5 por folha A4
typst compile --input modo=imprimir caderno.typ caderno-imprimir.pdf

# caderninhos separados (assinaturas) + capa, para costurar e colar a capa
typst compile --input modo=caderninhos caderno.typ caderno-caderninhos.pdf

# caderninhos com a costura aparente: capa e contracapa soltas, costuradas
# junto com o miolo, sem cola na lombada
typst compile --input modo=aparente caderno.typ caderno-aparente.pdf

# o mesmo, separado em arquivos para impressora sem frente e verso
./gerar-impressao.sh            # modo caderninhos
./gerar-impressao.sh aparente   # modo aparente
```

São 50 páginas. A capa e a quarta capa ficam numa folha só, com o verso em
branco, e o miolo tem as outras 48: 13 folhas A4 por caderno, contando a
capa.

## Customizar

Tudo fica em `caderno.typ`:

- a lista `livros`, no topo, com mês, país, título, autor e a
  pergunta-guia de cada livro;
- `leituras-fora-do-clube` e `paginas-livres`, que controlam quantas duplas
  extras e páginas pontilhadas o caderno tem;
- `caderninhos`, os tamanhos das assinaturas nos modos `caderninhos` e
  `aparente` (hoje 12 + 12 + 12 + 12 páginas, sem a capa e a quarta capa);
- os textos de cada página, nas funções `pagina-*`.

O miolo (o total de páginas menos a capa e a quarta capa) precisa continuar
múltiplo de 4 para a costura no meio funcionar. O arquivo avisa com um erro
se não for.

## Imprimir e costurar

### Um caderno só (modo `imprimir`)

1. Imprima `caderno-imprimir.pdf` em A4, frente e verso **virando na borda
   curta** (*flip on short edge*), escala 100% (sem "ajustar à página").
   Papel pólen/offset 90g para o miolo; a primeira folha (capa e
   quarta capa, com o verso em branco) pode ir num papel mais grosso, tipo 180g.
2. Mantenha as folhas na ordem que saíram, dobre cada uma ao meio e encaixe
   uma dentro da outra.
3. Fure a dobra com uma sovela em 3 pontos: no centro e a uns 7cm acima e
   abaixo dele.
4. Costure com linha encerada vermelha (uns 80cm por caderno): entre pelo
   furo do meio de fora para dentro, saia por um furo da ponta, entre pelo
   outro furo da ponta e volte pelo furo do meio, amarrando por dentro.

### Caderninhos separados com capa (modo `caderninhos`)

Recomendado para durar o ano todo: o miolo é dividido em 4 caderninhos
(12 + 12 + 12 + 12 páginas), que dobram melhor e abrem planos, com uma capa
separada em volta.

1. O primeiro lado do PDF é a **capa**: imprima só ele, de um lado só, em
   papel grosso (kraft 200g funciona bem). Os demais lados são o miolo:
   imprima em A4 frente e verso virando na borda curta, escala 100%, em
   papel pólen/offset 90g.
2. Dobre cada folha do miolo ao meio e monte os caderninhos na ordem em que
   as folhas saíram: cada caderninho tem 3 folhas. Empilhe os caderninhos na ordem.
3. Com a sovela, fure a dobra de cada caderninho nos mesmos 3 pontos: no
   centro e a uns 7cm acima e abaixo dele. Use o primeiro caderninho como
   gabarito para os outros.
4. Costure os caderninhos um no outro com a linha vermelha (uns 2m por
   caderno): costure o primeiro caderninho como no modo simples, sem
   amarrar no fim; apoie o segundo caderninho sobre ele e, ao sair por cada
   furo, passe a agulha por baixo da linha do caderninho anterior antes de
   voltar — é o ponto de ligação (*kettle stitch*) que amarra os
   caderninhos entre si. Repita até o último e amarre por dentro.
5. Passe cola PVA (cola branca) na lombada do miolo costurado, dobre a capa
   ao meio, encaixe o miolo dentro dela e cole a lombada na dobra da capa.
   Deixe secar prensado sob livros pesados.

### Caderninhos com a costura aparente (modo `aparente`)

O próximo protótipo: em vez de dobrar a capa em volta do miolo e colar a
lombada, a capa e a contracapa são folhas soltas, costuradas junto com os
caderninhos. A corrente de laços da costura fica aparente na lombada, sem
cola nenhuma — a linha vermelha vira o elemento visual do caderno.

1. O primeiro lado do PDF traz a contracapa à esquerda e a capa à direita,
   com uma linha tracejada no meio e marcas de furo perto dela. Imprima só
   ele, de um lado só, em papel grosso (kraft 200g), escala 100%, e corte a
   folha ao meio pela linha tracejada. Fure as duas capas nos pontos
   marcados: três furos a 7mm da borda da lombada, no centro e a 7cm acima
   e abaixo dele.
2. Os demais lados são o miolo, igual ao modo `caderninhos`: imprima em A4
   frente e verso virando na borda curta, escala 100%, em papel pólen 90g.
   Dobre cada folha ao meio e monte os 4 caderninhos na ordem (3 folhas
   cada). Fure a dobra de cada um nos mesmos três pontos das capas.
3. Costure com linha encerada vermelha (uns 2,5m por caderno), na ordem
   inversa à de leitura, empilhando cada peça sobre a anterior: contracapa
   (lado impresso para baixo), caderninho 4, 3, 2, 1 e por fim a capa (lado
   impresso para cima). Assim, no fim, a capa fica por cima sem precisar
   virar a pilha.
4. A primeira peça (a contracapa) se costura como no modo simples: entre
   pelo furo do meio pelo lado impresso, deixando uns 15cm de linha
   sobrando; saia pelo furo de cima, desça pela margem e entre pelo furo
   de baixo; volte por dentro e saia pelo furo do meio.
5. Cada caderninho seguinte entra como no modo `caderninhos`: entre pelo
   furo do meio, saia pelo de cima, passe a agulha por baixo da linha da
   peça anterior antes de voltar pelo mesmo furo (o laço de ligação,
   *kettle stitch*), atravesse por dentro até o furo de baixo, repita o
   laço e volte ao furo do meio. Aperte bem cada laço: sem cola, é a
   costura sozinha que segura o caderno.
6. A capa, por último, entra pelo lado de dentro: entre pelo furo do meio
   de dentro para fora, saia pelo furo de cima de fora para dentro fazendo
   o laço na peça anterior, atravesse por dentro até o furo de baixo,
   repita o laço, volte pelo furo do meio e amarre a linha no ponto
   vizinho, pelo lado de dentro da capa. Corte o excesso.

### Impressora sem frente e verso automático

`./gerar-impressao.sh` gera, na pasta `impressao/`, o modo `caderninhos`
(ou o modo `aparente`, com `./gerar-impressao.sh aparente`) separado em
arquivos:

- `0-capa.pdf`: a capa, de um lado só (verso em branco);
- para cada caderninho, `N-caderninho-N-frente.pdf` (a frente de cada
  folha) e `N-caderninho-N-verso.pdf` (o verso de cada folha).

Para cada caderninho:

1. Imprima o arquivo `frente`, em A4, escala 100%.
2. Pegue as folhas impressas e coloque de volta na bandeja para imprimir
   do outro lado, sem mudar a ordem delas.
3. Imprima o arquivo `verso`.

Cada impressora puxa o papel de um jeito. Antes de imprimir tudo, teste com
uma folha: imprima só a primeira página do `frente`, marque com um lápis
qual é a borda de cima e por qual lado ela entrou, coloque de volta e
imprima só a primeira página do `verso`. A página 2 precisa ficar atrás da
página 1, do mesmo lado do papel e sem ficar de cabeça para baixo. Quando
acertar, faça sempre do mesmo jeito.
