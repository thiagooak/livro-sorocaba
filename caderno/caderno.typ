// Caderno de leituras 2027 — Clube do Livro Desconectado
//
// Para customizar, edite a lista `livros` e os textos abaixo.
// Gerar os PDFs (veja o README.md):
//   typst compile caderno.typ caderno-leitura.pdf
//   typst compile --input modo=imprimir caderno.typ caderno-imprimir.pdf
//   typst compile --input modo=caderninhos caderno.typ caderno-caderninhos.pdf

// ---------------------------------------------------------------- dados

#let ano = 2027

// Um livro por mês, de janeiro a novembro. Dezembro é livre.
// `pergunta` é a pergunta-guia da dupla de páginas daquele livro.
#let livros = (
  (mes: "JAN", pais: "Finlândia", titulo: "O livro do verão", autor: "Tove Jansson",
   pergunta: "Que lugar deste livro você gostaria de guardar na memória?"),
  (mes: "FEV", pais: "Brasil", titulo: "Vidas secas", autor: "Graciliano Ramos",
   pergunta: "Como a paisagem molda as pessoas nesta história?"),
  (mes: "MAR", pais: "Austrália", titulo: "A Chegada", autor: "Shaun Tan",
   pergunta: "Que imagem ficou com você — e o que ela diz sem palavras?"),
  (mes: "ABR", pais: "Brasil", titulo: "Capitães da areia", autor: "Jorge Amado",
   pergunta: "A cidade protege, expulsa ou forma essas crianças?"),
  (mes: "MAI", pais: "Tanzânia", titulo: "Paraíso", autor: "Abdulrazak Gurnah",
   pergunta: "Onde você sentiu o poder agindo sobre a vida do protagonista?"),
  (mes: "JUN", pais: "Brasil", titulo: "Antes do baile verde", autor: "Lygia Fagundes Telles",
   pergunta: "Qual conto mais te pegou? O que ele esconde até o fim?"),
  (mes: "JUL", pais: "Nigéria", titulo: "O mundo se despedaça", autor: "Chinua Achebe",
   pergunta: "O que está desmoronando aqui: uma pessoa, uma cultura, um mundo?"),
  (mes: "AGO", pais: "Brasil", titulo: "Torto Arado", autor: "Itamar Vieira Junior",
   pergunta: "Como terra, família e memória se amarram neste livro?"),
  (mes: "SET", pais: "Afeganistão", titulo: "A cidade do sol", autor: "Khaled Hosseini",
   pergunta: "O que a amizade entre as protagonistas torna possível?"),
  (mes: "OUT", pais: "Brasil", titulo: "O avesso da pele", autor: "Jeferson Tenório",
   pergunta: "Que conversa entre pai e filho atravessa o livro inteiro?"),
  (mes: "NOV", pais: "Japão", titulo: "Norwegian Wood", autor: "Haruki Murakami",
   pergunta: "Como o livro fala de perda sem deixar de falar de vida?"),
)

// Quantas duplas de páginas para leituras fora do clube e páginas livres.
#let leituras-fora-do-clube = 6
#let paginas-livres = 8

// Tamanhos dos caderninhos (assinaturas) no modo `caderninhos`:
// cada um é um grupinho de folhas dobradas, costurado nos outros,
// com uma capa separada em volta. A soma precisa ser o total de páginas.
#let caderninhos = (16, 12, 12, 12)

// ---------------------------------------------------------------- estilo
// Mesmo espírito do site livro.sorocaba.br: branco, serifada, preto,
// destaques em azul sublinhado como os links.

#let azul = rgb("#0000ee")
#let cinza = rgb("#444444")
#let linha-cor = rgb("#999999")
#let ponto-cor = rgb("#bbbbbb")

#set text(font: ("Liberation Serif", "Times New Roman", "Times"), size: 11pt, lang: "pt")
#set par(leading: 0.65em, spacing: 0.55em)

// ---------------------------------------------------------------- peças

#let link-azul(texto) = text(fill: azul, underline(texto))

#let caixa() = box(
  width: 3.2mm, height: 3.2mm,
  stroke: 0.7pt + black, baseline: 20%,
)

#let linhas(n, largura: 100%) = block(spacing: 0mm)[
  #for _ in range(n) {
    v(6mm)
    line(length: largura, stroke: 0.45pt + linha-cor)
  }
]

#let pontos(altura) = box(width: 100%, height: altura)[
  #let passo = 5mm
  #for linha in range(int(altura / passo)) {
    place(top + left, dy: linha * passo)[
      #grid(
        columns: (1fr,) * 24,
        ..range(24).map(_ => align(center, circle(radius: 0.65pt, fill: ponto-cor))),
      )
    ]
  }
]

#let pergunta(texto, n-linhas: 3) = {
  text(style: "italic", size: 10.5pt, texto)
  linhas(n-linhas)
  v(7mm)
}

#let cabecalho(rotulo) = {
  text(fill: azul, size: 9.5pt, rotulo)
  v(6mm)
}

#let titulo-pagina(texto) = {
  text(size: 19pt, weight: "bold", texto)
  v(5mm)
}

// ---------------------------------------------------------------- páginas
// Cada função abaixo é uma página A5 do caderno, na ordem de leitura.

#let pagina-capa() = [
  #text(size: 25pt, weight: "bold")[Clube do Livro Desconectado]
  #v(4mm)
  #link-azul("Índice") #h(5mm) #link-azul("Sobre o Clube") #h(5mm)
  #link-azul("Livros Anteriores") #h(5mm) #link-azul("Coluninha")
  #v(16mm)
  #text(size: 20pt, weight: "bold")[Caderno de leituras]
  #v(2mm)
  #text(size: 14pt)[#ano]
  #v(12mm)
  Um caderno para anotar o que você achou dos livros do ano — e dos outros
  também. Escreva, desenhe, cole, rabisque. Sem pressa e sem tela.
  #v(6mm)
  De janeiro a novembro, um livro por mês, alternando Brasil e mundo.
  Dezembro é livre: sem encontro, sem livro obrigatório.
  #v(48mm)
  Este caderno é de
  #linhas(1)
]

#let pagina-como-usar() = [
  #cabecalho("Antes de começar")
  #titulo-pagina("Como usar este caderno")
  • Anote durante a leitura, não só depois. Uma frase basta.

  ○ Circule o que quiser levar para o encontro.

  ? Guarde as dúvidas: elas costumam render as melhores conversas.

  ★ Depois do encontro, registre uma ideia que não era sua.

  ✎ Desenhe sem vergonha. Ninguém vai corrigir.
  #v(8mm)
  #text(style: "italic")[O que espero das leituras deste ano:]
  #linhas(5)
]

#let pagina-mapa() = [
  #cabecalho("Mapa do ano")
  #titulo-pagina([Os onze livros de #ano])
  #for livro in livros {
    grid(
      columns: (7mm, 13mm, 1fr),
      caixa(), text(fill: azul, size: 8.5pt, weight: "bold", livro.mes),
      [
        #text(weight: "bold", size: 10.5pt, livro.titulo) \
        #text(fill: cinza, size: 8.5pt)[#livro.autor · #livro.pais]
      ],
    )
    v(2mm)
  }
  #v(2mm)
  DEZ — livre. Sem encontro, sem livro obrigatório.
  #v(3mm)
  #text(style: "italic", fill: cinza, size: 9.5pt)[
    Brasil e mundo, alternando — sem repetir país.
  ]
]

#let pagina-quero-ler() = [
  #cabecalho("Meu ano de leitura")
  #titulo-pagina("Quero ler também")
  #for _ in range(10) {
    grid(columns: (7mm, 1fr), caixa(), linhas(1))
    v(2.5mm)
  }
  #v(4mm)
  #text(style: "italic")[Uma meta gentil para o ano:]
  #linhas(3)
]

#let pagina-encontros() = [
  #cabecalho("Encontros")
  #titulo-pagina("Datas e lugares")
  #grid(
    columns: (18mm, 1fr),
    text(fill: cinza, size: 8pt, weight: "bold")[mês],
    text(fill: cinza, size: 8pt, weight: "bold")[data / lugar / quem foi],
  )
  #v(3mm)
  #for livro in livros {
    grid(
      columns: (18mm, 1fr),
      text(fill: azul, size: 8.5pt, weight: "bold", livro.mes),
      linhas(1),
    )
    v(2.5mm)
  }
  #grid(
    columns: (18mm, 1fr),
    text(fill: azul, size: 8.5pt, weight: "bold")[DEZ],
    text(style: "italic", fill: cinza)[livre — sem encontro],
  )
]

#let pagina-livro-esquerda(livro) = [
  #cabecalho[#livro.mes · #livro.pais]
  #text(size: 20pt, weight: "bold", livro.titulo)
  #v(2mm)
  #text(fill: cinza, livro.autor)
  #v(7mm)
  #caixa() #h(2mm) #text(fill: cinza, size: 9pt)[terminei de ler]
  #h(14mm)
  #caixa() #h(2mm) #text(fill: cinza, size: 9pt)[fui ao encontro]
  #v(10mm)
  #pergunta("Uma frase, cena ou imagem que ficou:")
  #pergunta(livro.pergunta)
  #pergunta("O que eu quero perguntar ou discutir no encontro:")
  #text(style: "italic", fill: cinza, size: 9pt)[mais anotações]
  #pontos(28mm)
]

#let pagina-livre-com-depois() = [
  #cabecalho("Espaço livre")
  #text(style: "italic", fill: cinza, size: 9.5pt)[escreva, desenhe, cole, rabisque]
  #v(4mm)
  #pontos(108mm)
  #line(length: 100%, stroke: 0.45pt + linha-cor)
  #v(4mm)
  #text(fill: azul, size: 9.5pt, weight: "bold")[Depois do encontro]
  #v(3mm)
  #pergunta("Uma ideia de outra pessoa que mudou minha leitura:", n-linhas: 2)
  #text(fill: cinza, size: 9.5pt)[Minha nota]
  #h(6mm)
  #for i in range(1, 6) {
    box(
      width: 6.8mm, height: 6.8mm, stroke: 0.7pt + black, radius: 50%,
      baseline: 30%, align(center + horizon, text(size: 8pt, str(i))),
    )
    h(2.5mm)
  }
  #h(4mm) #caixa() #h(2mm) #text(fill: cinza, size: 9pt)[recomendaria]
]

#let pagina-dezembro-esquerda() = [
  #cabecalho("DEZ · livre")
  #titulo-pagina("Dezembro livre")
  Sem encontro, sem livro obrigatório. Use como quiser: reler um favorito,
  ler fora do clube, presentear um livro, ou não ler nada.
  #v(8mm)
  #pergunta("O que eu li (ou reli) em dezembro:")
  #pergunta("Um livro que dei ou quero dar de presente:")
  #pergunta("O que fica deste ano de leituras:")
  #text(style: "italic", fill: cinza, size: 9pt)[mais anotações]
  #pontos(28mm)
]

#let pagina-livre() = [
  #cabecalho("Espaço livre")
  #text(style: "italic", fill: cinza, size: 9.5pt)[escreva, desenhe, cole, rabisque]
  #v(4mm)
  #pontos(150mm)
]

#let pagina-fora-do-clube-esquerda() = [
  #cabecalho("Fora do clube")
  #text(fill: cinza, size: 8.5pt, weight: "bold")[Título]
  #linhas(1)
  #v(7mm)
  #text(fill: cinza, size: 8.5pt, weight: "bold")[Autor(a)]
  #linhas(1)
  #v(9mm)
  #caixa() #h(2mm) #text(fill: cinza, size: 9pt)[terminei de ler]
  #v(10mm)
  #pergunta("Uma frase, cena ou imagem que ficou:")
  #pergunta("O que este livro mudou, confirmou ou bagunçou em mim?")
  #pergunta("Para quem eu indicaria — e por quê:")
  #text(style: "italic", fill: cinza, size: 9pt)[mais anotações]
  #pontos(24mm)
]

#let pagina-pontilhada() = [
  #cabecalho("Páginas livres")
  #pontos(162mm)
]

#let pagina-fim-do-ano() = [
  #cabecalho("Fim do ano")
  #titulo-pagina([Meu #ano em livros])
  #pergunta("O livro do ano foi:", n-linhas: 2)
  #pergunta("A conversa mais inesquecível foi sobre:", n-linhas: 2)
  #pergunta("O livro que eu releria:", n-linhas: 2)
  #pergunta("O que mais me surpreendeu:", n-linhas: 2)
  #pergunta("Em 2028, quero ler mais:", n-linhas: 2)
]

#let pagina-frases() = [
  #cabecalho("Frases para guardar")
  #for _ in range(6) {
    linhas(3)
    v(7mm)
  }
]

#let pagina-contracapa() = [
  #v(30mm)
  #text(style: "italic", size: 15pt)[
    Um ano, onze livros, muitas conversas — e um dezembro livre.
  ]
  #v(110mm)
  #text(fill: cinza, size: 9.5pt)[Clube do Livro Desconectado · Sorocaba]
  #v(3mm)
  #link-azul("livro.sorocaba.br")
  #v(4mm)
  #text(style: "italic", fill: cinza, size: 9.5pt)[
    Costurado à mão, com linha vermelha.
  ]
]

// ---------------------------------------------------------------- montagem

#let paginas = (
  (
    pagina-capa(),
    pagina-como-usar(),
    pagina-mapa(),
    pagina-quero-ler(),
    pagina-encontros(),
  )
    + livros.map(livro => (pagina-livro-esquerda(livro), pagina-livre-com-depois())).flatten()
    + (pagina-dezembro-esquerda(), pagina-livre())
    + range(leituras-fora-do-clube)
      .map(_ => (pagina-fora-do-clube-esquerda(), pagina-livre-com-depois()))
      .flatten()
    + range(paginas-livres).map(_ => pagina-pontilhada())
    + (pagina-fim-do-ano(), pagina-frases(), pagina-contracapa())
)

// Para costurar no meio, o total precisa ser múltiplo de 4.
#assert(
  calc.rem(paginas.len(), 4) == 0,
  message: "o caderno precisa de um total de páginas múltiplo de 4",
)

#let modo = sys.inputs.at("modo", default: "leitura")

// Uma página A5 posicionada num lado da folha A4 deitada.
// `lado` é "esquerda" ou "direita"; a margem maior fica junto à dobra.
#let pagina-na-folha(numero, lado) = box(
  width: 148.5mm, height: 210mm,
  inset: if lado == "esquerda" {
    (left: 12mm, right: 15mm, top: 12mm, bottom: 12mm)
  } else {
    (left: 15mm, right: 12mm, top: 12mm, bottom: 12mm)
  },
)[
  #paginas.at(numero - 1)
  #place(
    if lado == "esquerda" { bottom + left } else { bottom + right },
    text(fill: cinza, size: 8pt, str(numero)),
  )
]

#let folha(esq, dir) = grid(
  columns: (148.5mm, 148.5mm),
  pagina-na-folha(esq, "esquerda"),
  pagina-na-folha(dir, "direita"),
)

// Lados de folha (frente e verso de cada folha) de um bloco de páginas
// que começa na página `inicio` (1-based) e tem `quantidade` páginas,
// já na ordem de dobrar e encaixar.
#let lados-do-bloco(inicio, quantidade) = {
  let lados = ()
  for folha in range(int(quantidade / 4)) {
    lados.push((inicio + quantidade - 1 - 2 * folha, inicio + 2 * folha))
    lados.push((inicio + 1 + 2 * folha, inicio + quantidade - 2 - 2 * folha))
  }
  lados
}

#if modo == "imprimir" or modo == "caderninhos" {
  set page(width: 297mm, height: 210mm, margin: 0mm)
  let lados = ()
  if modo == "caderninhos" {
    // Primeiro lado: a capa separada (contracapa à esquerda, capa à
    // direita), para imprimir de um lado só em papel grosso.
    lados.push((paginas.len(), 1))
    // Depois, cada caderninho imposto separadamente, na ordem de empilhar.
    assert(
      caderninhos.sum() == paginas.len(),
      message: "a soma dos caderninhos precisa ser o total de páginas",
    )
    let inicio = 1
    for quantidade in caderninhos {
      assert(
        calc.rem(quantidade, 4) == 0,
        message: "cada caderninho precisa de um total de páginas múltiplo de 4",
      )
      lados += lados-do-bloco(inicio, quantidade)
      inicio += quantidade
    }
  } else {
    // Um caderno só: todas as folhas encaixadas umas dentro das outras.
    lados = lados-do-bloco(1, paginas.len())
  }
  for (i, (esq, dir)) in lados.enumerate() {
    folha(esq, dir)
    if i + 1 < lados.len() { pagebreak() }
  }
} else {
  // Ordem de leitura, uma página A5 por vez (para ler na tela).
  set page(
    width: 148.5mm, height: 210mm,
    margin: (inside: 15mm, outside: 12mm, top: 12mm, bottom: 12mm),
    numbering: "1",
    number-align: center,
  )
  for (i, pagina) in paginas.enumerate() {
    pagina
    if i + 1 < paginas.len() { pagebreak() }
  }
}
