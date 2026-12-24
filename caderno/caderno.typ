// Caderno de leituras 2027. Clube do Livro Desconectado
//
// Para customizar, edite a lista `livros` e os textos abaixo.
// Gerar os PDFs (veja o README.md):
//   typst compile caderno.typ caderno-leitura.pdf
//   typst compile --input modo=imprimir caderno.typ caderno-imprimir.pdf
//   typst compile --input modo=caderninhos caderno.typ caderno-caderninhos.pdf
//   typst compile --input modo=aparente caderno.typ caderno-aparente.pdf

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
   pergunta: "Que imagem ficou com você? O que ela diz sem palavras?"),
  (mes: "ABR", pais: "Brasil", titulo: "As meninas", autor: "Lygia Fagundes Telles",
   pergunta: "Como Lorena, Lia e Ana Clara enxergam o mesmo Brasil de 1973?"),
  (mes: "MAI", pais: "Tanzânia", titulo: "Paraíso", autor: "Abdulrazak Gurnah",
   pergunta: "Onde você sentiu o poder agindo sobre a vida do protagonista?"),
  (mes: "JUN", pais: "Brasil", titulo: "Relato de um certo Oriente", autor: "Milton Hatoum",
   pergunta: "Muitas vozes contam esta história: em qual você mais confiou?"),
  (mes: "JUL", pais: "Nigéria", titulo: "Hibisco roxo", autor: "Chimamanda Ngozi Adichie",
   pergunta: "Como a religião e o medo moldam a casa de Kambili?"),
  (mes: "AGO", pais: "Brasil", titulo: "O filho eterno", autor: "Cristovão Tezza",
   pergunta: "O que muda no pai ao longo do livro? E o que não muda?"),
  (mes: "SET", pais: "Afeganistão", titulo: "A cidade do sol", autor: "Khaled Hosseini",
   pergunta: "O que a amizade entre as protagonistas torna possível?"),
  (mes: "OUT", pais: "Brasil", titulo: "O avesso da pele", autor: "Jeferson Tenório",
   pergunta: "Que conversa entre pai e filho atravessa o livro inteiro?"),
  (mes: "NOV", pais: "China", titulo: "O problema dos três corpos", autor: "Cixin Liu",
   pergunta: "Se o contato chegasse amanhã, a humanidade estaria pronta?"),
)

// Quantas duplas de páginas para leituras fora do clube e páginas livres.
#let leituras-fora-do-clube = 6
#let paginas-livres = 9

// Tamanhos dos caderninhos (assinaturas) no modo `caderninhos`: cada um é
// um grupinho de folhas dobradas, costurado nos outros, com uma capa
// separada em volta. A capa (primeira página) e a quarta capa (última)
// ficam só na capa, então a soma precisa ser o total de páginas menos 2.
#let caderninhos = (12, 12, 12, 12)

// No modo `aparente` não há capa separada: a capa é a primeira página do
// primeiro caderninho e a quarta capa é a última do último, no mesmo papel
// do miolo, com uma página em branco atrás de cada uma. A costura fica à
// mostra na lombada, sem cola. A soma precisa ser o total de páginas mais
// as duas em branco.
#let caderninhos-aparente = (16, 12, 12, 12)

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
  #v(10mm)
  #text(size: 28pt, weight: "bold")[Caderno de leituras]
  #v(4mm)
  #text(size: 16pt)[#ano]
  #v(105mm)
  #text(fill: azul)[#underline("https://livro.sorocaba.br")]
]

#let pagina-como-usar() = [
  #cabecalho("Antes de começar")
  #titulo-pagina("Como usar este caderno")
  • O caderno é seu, faça o que achar melhor

  #v(8mm)
  #text(style: "italic")[O que espero das leituras deste ano:]
  #linhas(10)
  #v(10mm)
  Nome:
  #linhas(1)
]

#let nomes-dos-meses = (
  "Janeiro", "Fevereiro", "Março", "Abril", "Maio", "Junho",
  "Julho", "Agosto", "Setembro", "Outubro", "Novembro", "Dezembro",
)

// Os encontros são sempre na quarta quinta-feira do mês.
#let data-do-encontro(mes) = {
  let dia-1 = datetime(year: ano, month: mes, day: 1)
  // weekday(): 1 = segunda … 4 = quinta … 7 = domingo
  let primeira-quinta = 1 + calc.rem(4 - dia-1.weekday() + 7, 7)
  datetime(year: ano, month: mes, day: primeira-quinta + 21)
}

#let pagina-mapa() = [
  #cabecalho("Mapa do ano")
  #titulo-pagina("Clube")
  #for (i, livro) in livros.enumerate() {
    grid(
      columns: (7mm, 13mm, 1fr, 20mm),
      caixa(), text(fill: azul, size: 8.5pt, weight: "bold", livro.mes),
      [
        #text(weight: "bold", size: 10.5pt, livro.titulo) \
        #text(fill: cinza, size: 8.5pt)[#livro.autor · #livro.pais]
      ],
      align(right, text(size: 10.5pt, data-do-encontro(i + 1).display("[day]/[month]"))),
    )
    v(2mm)
  }
  #v(3mm)
  #text(style: "italic", fill: cinza, size: 9.5pt)[
    Brasil e mundo, alternando.
  ]
  #v(8mm)
  Encontros sempre na quarta quinta-feira do mês.

  Bretão: Av. Pereira da Silva, 900, Jardim Santa Rosália, Sorocaba.
]

#let pagina-quero-ler() = [
  #cabecalho("Meu ano de leitura")
  #titulo-pagina("Outras leituras")
  #for _ in range(10) {
    grid(columns: (7mm, 1fr), caixa(), linhas(1))
    v(2.5mm)
  }
  #v(4mm)
  #text(style: "italic")[Uma meta para o ano:]
  #linhas(3)
]

#let nota() = {
  for i in range(1, 6) {
    box(
      width: 6.8mm, height: 6.8mm, stroke: 0.7pt + black, radius: 50%,
      baseline: 30%, align(center + horizon, text(size: 8pt, str(i))),
    )
    h(2mm)
  }
}

#let nota-e-recomendacao() = {
  nota()
  v(4mm)
  caixa(); h(2mm); text(fill: cinza, size: 9pt)[recomendaria]
  h(10mm)
  caixa(); h(2mm); text(fill: cinza, size: 9pt)[não recomendaria]
}

#let pagina-livro-esquerda(mes, livro) = [
  #cabecalho[#nomes-dos-meses.at(mes - 1) · #livro.pais]
  #text(size: 20pt, weight: "bold", livro.titulo)
  #v(2mm)
  #text(fill: cinza, livro.autor)
  #v(6mm)
  #nota-e-recomendacao()
  #v(8mm)
  #caixa() #h(2mm) #text(fill: cinza, size: 9pt)[terminei de ler]
  #h(10mm)
  #caixa() #h(2mm) #text(fill: cinza, size: 9pt)[fui ao encontro]
  #v(10mm)
  #pergunta("Uma frase, cena ou imagem:", n-linhas: 3)
  #pergunta(livro.pergunta, n-linhas: 4)
  #pergunta("O que eu quero perguntar ou discutir:", n-linhas: 3)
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
  #nota()
  #v(6mm)
  #caixa() #h(2mm) #text(fill: cinza, size: 9pt)[terminei de ler]
  #v(10mm)
  #pergunta("Uma frase, cena ou imagem:", n-linhas: 4)
  #pergunta("Do que este livro fala, para mim?", n-linhas: 4)
  #pergunta("Se eu fosse levar este livro para o clube, o que eu perguntaria?", n-linhas: 3)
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
    “Sempre imaginei que o Paraíso fosse uma espécie de biblioteca.”
  ]
  #v(5mm)
  #text(fill: cinza)[Jorge Luis Borges]
  #v(105mm)
  #text(fill: cinza, size: 9.5pt)[Clube do Livro Desconectado · Sorocaba]
  #v(3mm)
  #link-azul("livro.sorocaba.br")
]

#let paginas = (
  (
    pagina-capa(),
    pagina-como-usar(),
    pagina-mapa(),
    pagina-quero-ler(),
  )
    + livros
      .enumerate()
      .map(((i, livro)) => (pagina-livro-esquerda(i + 1, livro), pagina-livre()))
      .flatten()
    + range(leituras-fora-do-clube)
      .map(_ => (pagina-fora-do-clube-esquerda(), pagina-livre()))
      .flatten()
    + range(paginas-livres).map(_ => pagina-pontilhada())
    + (pagina-fim-do-ano(), pagina-frases(), pagina-contracapa())
)

// A capa e a quarta capa ficam numa folha só, com o verso em branco. Para
// costurar no meio, o miolo (o resto) precisa ter um total múltiplo de 4.
#assert(
  calc.rem(paginas.len() - 2, 4) == 0,
  message: "o miolo (todas as páginas menos a capa e a quarta capa) precisa ter um total de páginas múltiplo de 4",
)

// Páginas do modo `aparente`: as mesmas, com uma em branco atrás da capa
// e outra antes da quarta capa.
#let paginas-aparente = (
  (paginas.first(), [])
    + paginas.slice(1, paginas.len() - 1)
    + ([], paginas.last())
)

#let modo = sys.inputs.at("modo", default: "leitura")

// As duas primeiras páginas e as duas últimas (verso do caderno) ficam sem
// número.
#let tem-numero(numero, total) = numero > 2 and numero < total - 1

// Uma página A5 posicionada num lado da folha A4 deitada.
// `lado` é "esquerda" ou "direita"; a margem maior fica junto à dobra.
#let pagina-na-folha(numero, lado, paginas-uso) = box(
  width: 148.5mm, height: 210mm,
  inset: if lado == "esquerda" {
    (left: 12mm, right: 15mm, top: 12mm, bottom: 12mm)
  } else {
    (left: 15mm, right: 12mm, top: 12mm, bottom: 12mm)
  },
)[
  #paginas-uso.at(numero - 1)
  #if tem-numero(numero, paginas-uso.len()) {
    place(
      if lado == "esquerda" { bottom + left } else { bottom + right },
      text(fill: cinza, size: 8pt, str(numero)),
    )
  }
]


// `none` é uma página em branco (o verso da capa e da quarta capa).
#let folha(esq, dir, paginas-uso) = grid(
  columns: (148.5mm, 148.5mm),
  if esq != none { pagina-na-folha(esq, "esquerda", paginas-uso) },
  if dir != none { pagina-na-folha(dir, "direita", paginas-uso) },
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

// Para impressoras sem frente e verso automático dá para gerar só uma
// parte e só um lado das folhas (veja o gerar-impressao.sh):
//   --input parte=capa | 1 | 2 | ...   (modos `caderninhos` e `aparente`)
//   --input lado=frente | verso
#let parte = sys.inputs.at("parte", default: none)
#let lado = sys.inputs.at("lado", default: none)

// Quantos caderninhos existem, para o gerar-impressao.sh.
#metadata(
  if modo == "aparente" { caderninhos-aparente.len() } else { caderninhos.len() },
) <caderninhos>

#if modo == "imprimir" or modo == "caderninhos" or modo == "aparente" {
  set page(width: 297mm, height: 210mm, margin: 0mm)
  // Cada lado de folha: (esquerda, direita, parte, lado).
  let marcar(lados, nome) = lados
    .enumerate()
    .map(((i, (esq, dir))) => (esq, dir, nome, if calc.even(i) { "frente" } else { "verso" }))
  let paginas-uso = if modo == "aparente" { paginas-aparente } else { paginas }
  let lados = ()
  if modo == "caderninhos" or modo == "aparente" {
    // Cada caderninho imposto separadamente, na ordem de empilhar. No modo
    // `caderninhos` o primeiro lado é a capa separada (contracapa à
    // esquerda, capa à direita), para imprimir de um lado só em papel
    // grosso; no modo `aparente` não há capa separada.
    let tamanhos = if modo == "aparente" { caderninhos-aparente } else { caderninhos }
    if modo == "caderninhos" {
      lados.push((paginas.len(), 1, "capa", "frente"))
    }
    assert(
      tamanhos.sum() == paginas-uso.len() - if modo == "aparente" { 0 } else { 2 },
      message: "a soma dos caderninhos não bate com o total de páginas do modo",
    )
    let inicio = if modo == "aparente" { 1 } else { 2 }
    for (n, quantidade) in tamanhos.enumerate() {
      assert(
        calc.rem(quantidade, 4) == 0,
        message: "cada caderninho precisa de um total de páginas múltiplo de 4",
      )
      lados += marcar(lados-do-bloco(inicio, quantidade), str(n + 1))
      inicio += quantidade
    }
  } else {
    // Um caderno só: todas as folhas encaixadas umas dentro das outras. A
    // folha de fora tem a capa e a quarta capa, com o verso em branco.
    let n = paginas.len()
    let posicao-para-pagina(pos) = if pos == 1 { 1 } else if pos == 2 or pos == n + 1 {
      none
    } else if pos == n + 2 { n } else { pos - 1 }
    lados = marcar(
      lados-do-bloco(1, n + 2).map(((esq, dir)) => (posicao-para-pagina(esq), posicao-para-pagina(dir))),
      "1",
    )
  }
  lados = lados.filter(((_, _, p, l)) => (
    (parte == none or p == parte) and (lado == none or l == lado)
  ))
  assert(lados.len() > 0, message: "nenhum lado de folha para essa parte e lado")
  // Só o verso: da última folha para a primeira, que é a ordem em que as
  // folhas voltam para a bandeja depois de impressa a frente.
  if lado == "verso" { lados = lados.rev() }
  for (i, (esq, dir, ..)) in lados.enumerate() {
    folha(esq, dir, paginas-uso)
    if i + 1 < lados.len() { pagebreak() }
  }
} else {
  // Ordem de leitura, uma página A5 por vez (para ler na tela).
  set page(
    width: 148.5mm, height: 210mm,
    margin: (inside: 15mm, outside: 12mm, top: 12mm, bottom: 12mm),
    footer: context {
      let numero = here().page()
      if tem-numero(numero, paginas.len()) { align(center, str(numero)) }
    },
  )
  for (i, pagina) in paginas.enumerate() {
    pagina
    if i + 1 < paginas.len() { pagebreak() }
  }
}
