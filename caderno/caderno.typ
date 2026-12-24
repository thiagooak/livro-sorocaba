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
// `publicacao` é o ano da primeira edição, no original.
// `pergunta` é a pergunta-guia da página daquele livro.
// `sobre-livro`, `sobre-autor` e `sobre-pais` são os parágrafos curtos da
// página; `sobre-pais` fica `none` quando o livro é do Brasil.
#let livros = (
  (mes: "JAN", pais: "Finlândia", titulo: "O livro do verão", autor: "Tove Jansson",
   publicacao: 1972,
   pergunta: "Que lugar deste livro você gostaria de guardar na memória?",
   sobre-livro: [Sofia, de seis anos, e a avó passam o verão numa pequena ilha do golfo da Finlândia. São capítulos curtos, quase contos, sobre o mar, o tempo, a natureza e a velhice.],
   sobre-autor: [Tove Jansson (1914–2001) foi escritora, pintora e ilustradora, criadora dos Mumins. A avó e a menina do livro foram inspiradas na mãe e na sobrinha dela.],
   sobre-pais: [A Finlândia tem cerca de 5,6 milhões de habitantes e duas línguas oficiais, o finlandês e o sueco. Tove escrevia em sueco, a língua da minoria a que pertencia.]),
  (mes: "FEV", pais: "Brasil", titulo: "Vidas secas", autor: "Graciliano Ramos",
   publicacao: 1938,
   pergunta: "Como a paisagem molda as pessoas nesta história?",
   sobre-livro: [Fabiano, sinhá Vitória, os dois filhos e a cachorra Baleia fogem da seca pelo sertão nordestino. Os capítulos podem ser lidos quase como contos separados.],
   sobre-autor: [Graciliano Ramos (1892–1953) nasceu em Quebrangulo, Alagoas, e foi prefeito de Palmeira dos Índios. Foi preso em 1936 pelo governo Vargas, o que contou em _Memórias do cárcere_.],
   sobre-pais: none),
  (mes: "MAR", pais: "Austrália", titulo: "A Chegada", autor: "Shaun Tan",
   publicacao: 2006,
   pergunta: "Que imagem ficou com você? O que ela diz sem palavras?",
   sobre-livro: [Um romance gráfico sem nenhuma palavra. Um homem deixa a família para trás e tenta recomeçar a vida num país estranho, onde não entende a língua, os costumes nem os objetos.],
   sobre-autor: [Shaun Tan (1974) é ilustrador e escritor, filho de pai malaio de origem chinesa. Ganhou o Oscar de curta de animação em 2011, com a adaptação do seu livro _The Lost Thing_.],
   sobre-pais: [A Austrália tem cerca de 27 milhões de habitantes, e cerca de um terço deles nasceu em outro país. Antes da colonização britânica, a terra era habitada havia dezenas de milhares de anos pelos povos aborígenes.]),
  (mes: "ABR", pais: "Brasil", titulo: "As meninas", autor: "Lygia Fagundes Telles",
   publicacao: 1973,
   pergunta: "Como Lorena, Lia e Ana Clara enxergam o mesmo Brasil de 1973?",
   sobre-livro: [Três universitárias dividem um pensionato de freiras em São Paulo, durante a ditadura militar: Lorena, rica e sonhadora; Lia, militante de esquerda; e Ana Clara, bonita e perdida nas drogas.],
   sobre-autor: [Lygia Fagundes Telles (1918–2022) nasceu em São Paulo e é uma das grandes contistas brasileiras. Foi da Academia Brasileira de Letras e ganhou o Prêmio Camões em 2005.],
   sobre-pais: none),
  (mes: "MAI", pais: "Tanzânia", titulo: "Paraíso", autor: "Abdulrazak Gurnah",
   publicacao: 1994,
   pergunta: "Onde você sentiu o poder agindo sobre a vida do protagonista?",
   sobre-livro: [Yusuf tem doze anos quando deixa a casa dos pais para viver com o tio Aziz, um comerciante rico. Ele cresce entre lojas e caravanas pelo interior da África Oriental, pouco antes da Primeira Guerra.],
   sobre-autor: [Abdulrazak Gurnah (1948) nasceu em Zanzibar e chegou à Inglaterra como refugiado em 1968. Foi professor de literatura e ganhou o Nobel de Literatura em 2021.],
   sobre-pais: [A Tanzânia nasceu em 1964, da união de Tanganica com as ilhas de Zanzibar. Por séculos, a costa foi um ponto de encontro de comerciantes africanos, árabes e indianos no oceano Índico.]),
  (mes: "JUN", pais: "Brasil", titulo: "Relato de um certo Oriente", autor: "Milton Hatoum",
   publicacao: 1989,
   pergunta: "Muitas vozes contam esta história: em qual você mais confiou?",
   sobre-livro: [Uma mulher volta a Manaus e reconstrói, a partir de várias vozes, a história da família libanesa que a criou. Foi o primeiro romance do autor e ganhou o Prêmio Jabuti.],
   sobre-autor: [Milton Hatoum (1952) nasceu em Manaus, numa família de origem libanesa. Também escreveu _Dois irmãos_ e _Cinzas do Norte_.],
   sobre-pais: none),
  (mes: "JUL", pais: "Nigéria", titulo: "Hibisco roxo", autor: "Chimamanda Ngozi Adichie",
   publicacao: 2003,
   pergunta: "Como a religião e o medo moldam a casa de Kambili?",
   sobre-livro: [Kambili, de quinze anos, vive em Enugu sob o controle de um pai muito religioso e violento. Uma temporada na casa da tia, em Nsukka, muda o jeito como ela vê o mundo.],
   sobre-autor: [Chimamanda Ngozi Adichie (1977) cresceu em Nsukka e hoje divide a vida entre a Nigéria e os Estados Unidos. Também escreveu _Americanah_ e _Sejamos todos feministas_.],
   sobre-pais: [A Nigéria é o país mais populoso da África, com mais de 200 milhões de habitantes e centenas de línguas. Ficou independente do Reino Unido em 1960 e passou boa parte das décadas seguintes sob governos militares.]),
  (mes: "AGO", pais: "Brasil", titulo: "O filho eterno", autor: "Cristovão Tezza",
   publicacao: 2007,
   pergunta: "O que muda no pai ao longo do livro? E o que não muda?",
   sobre-livro: [Um romance baseado na vida do autor. Um escritor ainda sem sucesso vê o primeiro filho nascer com síndrome de Down e conta, sem se poupar, como aprendeu a ser pai.],
   sobre-autor: [Cristovão Tezza (1952) nasceu em Lages, Santa Catarina, e mora em Curitiba, onde foi professor da Universidade Federal do Paraná. _O filho eterno_ ganhou o Prêmio Jabuti.],
   sobre-pais: none),
  (mes: "SET", pais: "Afeganistão", titulo: "A cidade do sol", autor: "Khaled Hosseini",
   publicacao: 2007,
   pergunta: "O que a amizade entre as protagonistas torna possível?",
   sobre-livro: [Mariam cresce à margem, filha ilegítima de um homem rico de Herat. Laila nasce quase vinte anos depois, numa família de Cabul. A história das duas atravessa décadas de guerra no país.],
   sobre-autor: [Khaled Hosseini (1965) nasceu em Cabul e vive nos Estados Unidos desde 1980, onde trabalhou como médico. Ficou conhecido com _O caçador de pipas_.],
   sobre-pais: [O Afeganistão é um país montanhoso entre a Ásia Central e o Sul da Ásia, com mais de 40 milhões de habitantes. Viveu mais de quarenta anos de guerra a partir da invasão soviética de 1979, e o Talibã governa o país desde 2021.]),
  (mes: "OUT", pais: "Brasil", titulo: "O avesso da pele", autor: "Jeferson Tenório",
   publicacao: 2020,
   pergunta: "Que conversa entre pai e filho atravessa o livro inteiro?",
   sobre-livro: [Pedro reconstrói a vida do pai, Henrique, um professor negro de Porto Alegre morto numa abordagem policial. Ganhou o Prêmio Jabuti de 2021.],
   sobre-autor: [Jeferson Tenório (1977) nasceu no Rio de Janeiro e cresceu em Porto Alegre, onde foi professor em escolas. _O avesso da pele_ é o seu terceiro romance.],
   sobre-pais: none),
  (mes: "NOV", pais: "China", titulo: "O problema dos três corpos", autor: "Cixin Liu",
   publicacao: 2008,
   pergunta: "O que a ciência significa para as personagens deste livro?",
   sobre-livro: [O livro começa durante a Revolução Cultural, quando uma jovem astrofísica vê o pai, professor de física, ser morto pelos Guardas Vermelhos. Décadas depois, cientistas começam a morrer em Pequim e um pesquisador entra num estranho jogo de realidade virtual.],
   sobre-autor: [Cixin Liu (1963) trabalhou por anos como engenheiro numa usina elétrica e escrevia ficção científica nas horas vagas. Foi o primeiro autor asiático a ganhar o Prêmio Hugo de melhor romance, em 2015.],
   sobre-pais: [A China tem cerca de 1,4 bilhão de habitantes. A Revolução Cultural (1966 a 1976), onde o livro começa, perseguiu intelectuais e cientistas em todo o país.]),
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

// Uma linha de pontinhos, como os das páginas livres, para escrever em cima.
#let linha-pontilhada(colunas: 24) = grid(
  columns: (1fr,) * colunas,
  ..range(colunas).map(_ => align(center, circle(radius: 0.65pt, fill: ponto-cor))),
)

// Como `linhas`, mas com fileiras de pontinhos no lugar da linha sólida.
#let linhas-pontilhadas(n) = block(spacing: 0mm)[
  #for _ in range(n) {
    v(6mm)
    linha-pontilhada()
  }
]

#let pergunta(texto, n-linhas: 3, pontilhado: false) = {
  text(style: "italic", size: 10.5pt, texto)
  if pontilhado { linhas-pontilhadas(n-linhas) } else { linhas(n-linhas) }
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
]

#let pagina-como-usar() = [
  #text(style: "italic")[O que espero das leituras deste ano?]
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
  #titulo-pagina("Livros do Clube")
  #for (i, livro) in livros.enumerate() {
    let dia = data-do-encontro(i + 1).display("[day]")
    let mes = nomes-dos-meses.at(i).slice(0, 3)
    grid(
      columns: (7mm, 16mm, 1fr),
      caixa(), text(fill: azul, size: 8.5pt, weight: "bold")[#dia/#mes],
      [
        #text(weight: "bold", size: 10.5pt, livro.titulo) \
        #text(fill: cinza, size: 8.5pt)[#livro.autor · #livro.pais]
      ],
    )
    v(2mm)
  }
  #v(8mm)
  Encontros sempre na quarta quinta-feira do mês.

  Bretão: Av. Pereira da Silva, 900, Jardim Santa Rosália, Sorocaba.
]

#let pagina-quero-ler() = [
  #titulo-pagina("Outros livros")
  #for _ in range(18) {
    grid(columns: (7mm, 1fr), align: bottom, caixa(), linha-pontilhada(colunas: 22))
    v(4mm)
  }
]

// Uma estrela vazia de cinco pontas, para pintar.
#let estrela(raio: 3.6mm) = {
  let pontas = range(10).map(i => {
    let r = if calc.even(i) { raio } else { raio * 0.42 }
    let angulo = -90deg + i * 36deg
    (raio + r * calc.cos(angulo), raio + r * calc.sin(angulo))
  })
  box(width: 2 * raio, height: 2 * raio, baseline: 25%,
    place(polygon(stroke: 0.7pt + black, ..pontas)))
}

// A nota do livro: cinco estrelas para pintar.
#let nota() = {
  for i in range(5) {
    estrela()
    if i < 4 { h(2.5mm) }
  }
}

#let opcao(texto) = {
  caixa(); h(2mm); text(fill: cinza, size: 9pt, texto)
}

#let pagina-livro-esquerda(mes, livro) = [
  #cabecalho[#nomes-dos-meses.at(mes - 1) · #livro.pais]
  #text(size: 20pt, weight: "bold", livro.titulo)
  #v(2mm)
  #text(fill: cinza)[#livro.autor · #livro.publicacao]
  #v(6mm)
  #nota()
  #v(5mm)
  #opcao[recomendaria] #h(1fr) #opcao[terminei de ler] #h(1fr) #opcao[fui ao encontro]
  #v(8mm)
  #set par(justify: true, leading: 0.6em, spacing: 1em)
  #text(size: 10pt)[
    #livro.sobre-livro

    #livro.sobre-autor

    #if livro.sobre-pais != none { livro.sobre-pais }
  ]
  #v(1fr)
  #set par(spacing: 0.9em)
  #for p in ("Que frase, cena ou imagem ficou comigo?", livro.pergunta, "O que eu quero perguntar ou discutir?") {
    text(style: "italic", size: 10.5pt, p)
    parbreak()
  }
]

#let pagina-livre() = [
  #pontos(180mm)
]

#let pagina-fora-do-clube-esquerda() = [
  #text(fill: cinza, size: 8.5pt, weight: "bold")[Título]
  #linhas-pontilhadas(1)
  #v(7mm)
  #text(fill: cinza, size: 8.5pt, weight: "bold")[Autor(a)]
  #linhas-pontilhadas(1)
  #v(9mm)
  #nota()
  #v(6mm)
  #opcao[terminei de ler]
  #v(10mm)
  #pergunta("Que frase, cena ou imagem ficou comigo?", n-linhas: 4, pontilhado: true)
  #pergunta("Do que este livro fala, para mim?", n-linhas: 4, pontilhado: true)
  #pergunta("Se eu fosse levar este livro para o clube, o que eu perguntaria?", n-linhas: 3, pontilhado: true)
]

#let pagina-pontilhada() = [
  #pontos(180mm)
]

#let pagina-fim-do-ano() = [
  #titulo-pagina([Meu #ano em livros])
  #pergunta("Qual foi o livro do ano?", n-linhas: 2, pontilhado: true)
  #pergunta("Sobre o que foi a conversa mais inesquecível?", n-linhas: 2, pontilhado: true)
  #pergunta("Que livro eu releria?", n-linhas: 2, pontilhado: true)
  #pergunta("O que mais me surpreendeu?", n-linhas: 2, pontilhado: true)
  #pergunta([O que eu quero ler mais em #(ano + 1)?], n-linhas: 2, pontilhado: true)
]

#let pagina-frases() = [
  #titulo-pagina("Frases para guardar")
  #for _ in range(6) {
    linhas-pontilhadas(3)
    v(5mm)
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
  // O número fica na margem de baixo, fora da área do conteúdo, como no
  // modo de leitura, para não ficar em cima do que vai no pé da página.
  #if tem-numero(numero, paginas-uso.len()) {
    place(
      if lado == "esquerda" { bottom + left } else { bottom + right },
      dy: 6mm,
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
