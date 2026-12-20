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
```

São 52 páginas, ou seja, 13 folhas A4 por caderno.

## Customizar

Tudo fica em `caderno.typ`:

- a lista `livros`, no topo, com mês, país, título, autor e a
  pergunta-guia de cada livro;
- `leituras-fora-do-clube` e `paginas-livres`, que controlam quantas duplas
  extras e páginas pontilhadas o caderno tem;
- os textos de cada página, nas funções `pagina-*`.

O total de páginas precisa continuar múltiplo de 4 para a costura no meio
funcionar — o arquivo avisa com um erro se não for.

## Imprimir e costurar

1. Imprima `caderno-imprimir.pdf` em A4, frente e verso **virando na borda
   curta** (*flip on short edge*), escala 100% (sem "ajustar à página").
   Papel pólen/offset 90g para o miolo; a primeira folha (capa e
   contracapa) pode ir num papel mais grosso, tipo 180g.
2. Mantenha as folhas na ordem que saíram, dobre cada uma ao meio e encaixe
   uma dentro da outra.
3. Fure a dobra com uma sovela em 3 pontos: no centro e a uns 7cm acima e
   abaixo dele.
4. Costure com linha encerada vermelha (uns 80cm por caderno): entre pelo
   furo do meio de fora para dentro, saia por um furo da ponta, entre pelo
   outro furo da ponta e volte pelo furo do meio, amarrando por dentro.
