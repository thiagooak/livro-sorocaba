// Gerador do site do Clube do Livro Desconectado.
// Sem dependências: só Node (>= 18).
//
//   node build.mjs          gera o site em dist/
//   node build.mjs --serve  gera e serve em http://localhost:3000 (refaz a cada página aberta)

import fs from 'node:fs';
import path from 'node:path';
import http from 'node:http';
import { fileURLToPath } from 'node:url';

const SITE = 'https://livro.sorocaba.br';
const ROOT = path.dirname(fileURLToPath(import.meta.url));
const SRC = path.join(ROOT, 'src');
const PUBLIC = path.join(ROOT, 'public');
const DIST = path.join(ROOT, 'dist');

const MESES = ['Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho', 'Julho',
    'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro'];

// --- utilidades ---

// "2026-08-29" -> { dia: 29, mes: "Agosto", ano: 2026 }
function partes(data) {
    const m = /^(\d{4})-(\d{2})-(\d{2})$/.exec(data ?? '');
    if (!m) throw new Error(`data inválida: "${data}" (use AAAA-MM-DD)`);
    return { ano: +m[1], mes: MESES[+m[2] - 1], dia: +m[3] };
}

// "2026-08-29" -> "29 de Agosto de 2026"
function dataExtenso(data) {
    const { dia, mes, ano } = partes(data);
    return `${dia} de ${mes} de ${ano}`;
}

function attr(texto) {
    return String(texto).replace(/&/g, '&amp;').replace(/"/g, '&quot;')
        .replace(/</g, '&lt;').replace(/>/g, '&gt;');
}

function indentar(html, espacos) {
    const pad = ' '.repeat(espacos);
    return html.trim().split('\n').map((l) => (l.trim() ? pad + l : '')).join('\n');
}

// Lê um arquivo com cabeçalho:
//   ---
//   chave: valor
//   ---
//   <corpo em HTML>
function ler(arquivo) {
    const texto = fs.readFileSync(arquivo, 'utf8');
    const m = /^---\r?\n([\s\S]*?)\r?\n---\r?\n?([\s\S]*)$/.exec(texto);
    if (!m) return { meta: {}, corpo: texto };
    const meta = {};
    for (const linha of m[1].split(/\r?\n/)) {
        if (!linha.trim() || linha.trim().startsWith('#')) continue;
        const i = linha.indexOf(':');
        if (i === -1) throw new Error(`${arquivo}: linha sem ":" no cabeçalho: ${linha}`);
        meta[linha.slice(0, i).trim()] = linha.slice(i + 1).trim();
    }
    return { meta, corpo: m[2] };
}

function lerPasta(pasta) {
    const dir = path.join(SRC, pasta);
    return fs.readdirSync(dir)
        .filter((f) => f.endsWith('.html'))
        .map((f) => ({ arquivo: f, ...ler(path.join(dir, f)) }));
}

// País -> código de duas letras, para a bandeira. Para um país novo, adicione aqui.
const PAISES = {
    'Afeganistão': 'AF', 'Alemanha': 'DE', 'Austrália': 'AU', 'Brasil': 'BR', 'China': 'CN',
    'EUA': 'US', 'Finlândia': 'FI', 'Irã': 'IR', 'Irlanda': 'IE', 'Japão': 'JP',
    'Nigéria': 'NG', 'Tanzânia': 'TZ',
};

// "Brasil" -> "🇧🇷"
function bandeira(pais) {
    const codigo = PAISES[pais];
    if (!codigo) throw new Error(`bandeira: país desconhecido "${pais}" (adicione em PAISES no build.mjs)`);
    return String.fromCodePoint(...[...codigo].map((c) => 0x1f1e6 + c.charCodeAt(0) - 65));
}

// src/proximos.txt: uma linha por livro, "data | país | título | autor | link".
function lerProximos() {
    const arquivo = path.join(SRC, 'proximos.txt');
    if (!fs.existsSync(arquivo)) return [];
    return fs.readFileSync(arquivo, 'utf8').split(/\r?\n/)
        .filter((l) => l.trim() && !l.trim().startsWith('#'))
        .map((l) => {
            const [data, pais, titulo, autor, link] = l.split('|').map((c) => c.trim());
            if (!titulo || !autor) throw new Error(`src/proximos.txt: linha incompleta: ${l}`);
            partes(data); // valida a data
            return { data, pais, titulo, autor, link };
        })
        .sort((a, b) => a.data.localeCompare(b.data));
}

function exigir(item, campos, onde) {
    for (const c of campos) {
        if (!item.meta[c]) throw new Error(`${onde}/${item.arquivo}: falta o campo "${c}"`);
    }
}

// --- páginas ---

const layout = () => fs.readFileSync(path.join(SRC, 'layout.html'), 'utf8');

function pagina({ url, titulo, ogTitulo = titulo, descricao = titulo, imagem, imagemAlt, conteudo }) {
    const og = imagem
        ? [
              `        <meta property="og:image" content="${attr(SITE + imagem)}" />`,
              imagemAlt ? `        <meta property="og:image:alt" content="${attr(imagemAlt)}" />` : '',
          ].filter(Boolean).join('\n')
        : '';
    const valores = {
        titulo: attr(titulo),
        descricao: attr(descricao),
        og_titulo: attr(ogTitulo),
        url: attr(SITE + url),
        og_imagem: og,
        conteudo: indentar(conteudo, 8),
    };
    return layout()
        .replace(/\{\{(\w+)\}\}/g, (_, chave) => {
            if (!(chave in valores)) throw new Error(`layout.html: {{${chave}}} desconhecido`);
            return valores[chave];
        })
        .replace(/\n\n\n+/g, '\n\n');
}

function blocoLivro(livro) {
    const m = livro.meta;
    return `<img
    src="${attr(m.capa)}"
    alt="${attr(m.capa_alt)}"
/>

<h3>
    ${m.titulo}
    <br />
    <small style="font-weight: normal">${m.creditos}</small>
    <br />
    <small style="font-weight: normal">${m.pais}</small>
</h3>

${livro.corpo.trim()}`;
}

function gerar() {
    const saida = new Map(); // caminho em dist/ -> html

    // Livros: o de data mais recente é o atual (/), os outros vão para /anteriores.
    const livros = lerPasta('livros').sort((a, b) => b.meta.data?.localeCompare(a.meta.data));
    livros.forEach((l) => exigir(l, ['titulo', 'autor', 'creditos', 'pais', 'data', 'capa', 'capa_alt'], 'src/livros'));
    const [atual, ...anteriores] = livros;

    if (atual) {
        const m = atual.meta;
        const { dia, mes } = partes(m.data);
        const encontro = m.encontro ?? `dia ${dataExtenso(m.data)} às ${m.hora ?? '19h'} no ${m.local ?? 'Bretão'}`;
        const extras = [
            `<p>
    Discussão Presencial:
    <a href="/clube-do-livro.ics">${encontro}</a>
</p>`,
        ];
        if (m.link) {
            extras.push(`<p>
    ${m.preco ? `${m.preco} na ` : ''}<a href="${attr(m.link)}" target="_blank">${m.loja ?? 'loja'}</a>
</p>`);
        }
        const proximos = lerProximos().filter((p) => p.data > m.data);
        const listaProximos = proximos.length
            ? `\n\n<h2>Próximos Livros</h2>\n\n<ul>\n` + proximos
                  .map((p) => {
                      const titulo = p.link ? `<a href="${attr(p.link)}" target="_blank">${p.titulo}</a>` : p.titulo;
                      const mes = partes(p.data).mes.slice(0, 3);
                      return `    <li>${mes} <span title="${attr(p.pais)}">${bandeira(p.pais)}</span> ${titulo} de ${p.autor}</li>`;
                  })
                  .join('\n') + `\n</ul>`
            : '';
        saida.set('index.html', pagina({
            url: '/',
            titulo: 'Clube do Livro Desconectado',
            descricao: `${dia} de ${mes}.\n${m.titulo}, por ${m.autor}.\n${m.resumo ?? ''}`.trim(),
            imagem: m.capa_og ?? m.capa,
            imagemAlt: m.capa_alt,
            conteudo: `<h2>Livro Atual</h2>\n\n${blocoLivro(atual)}\n\n${extras.join('\n\n')}${listaProximos}`,
        }));
    }

    saida.set('anteriores/index.html', pagina({
        url: '/anteriores',
        titulo: 'Livros Anteriores',
        conteudo: `<h2>Livros Anteriores</h2>\n\n` + anteriores
            .map((l) => `<p>${dataExtenso(l.meta.data)}</p>\n${blocoLivro(l)}`)
            .join('\n\n<hr />\n\n'),
    }));

    // Coluninha: cada src/coluninha/X.html vira /coluninha/X.html (mesmo nome de arquivo).
    const posts = lerPasta('coluninha').sort((a, b) => b.meta.data?.localeCompare(a.meta.data));
    for (const p of posts) {
        exigir(p, ['titulo', 'data'], 'src/coluninha');
        const m = p.meta;
        saida.set(`coluninha/${p.arquivo}`, pagina({
            url: `/coluninha/${p.arquivo}`,
            titulo: 'Coluninha',
            ogTitulo: `Coluninha: ${m.titulo}`,
            descricao: m.descricao ?? m.titulo,
            imagem: m.imagem,
            imagemAlt: m.imagem_alt,
            conteudo: `<h2>${m.titulo}</h2>

<p>${dataExtenso(m.data)}<br />
    por ${m.autor ?? 'Thiago Carvalho'}</p>

${p.corpo.trim()}`,
        }));
    }
    saida.set('coluninha/index.html', pagina({
        url: '/coluninha',
        titulo: 'Coluninha',
        conteudo: `<h2>Coluninha</h2>\n\n<ul>\n` + posts
            .map((p) => `    <li>
        <a href="/coluninha/${p.arquivo}">${dataExtenso(p.meta.data)} - ${p.meta.titulo}</a>
    </li>`)
            .join('\n') + `\n</ul>`,
    }));

    // Páginas soltas: src/paginas/X.html vira /X (dist/X/index.html).
    for (const p of lerPasta('paginas')) {
        const nome = p.arquivo.replace(/\.html$/, '');
        exigir(p, ['titulo'], 'src/paginas');
        saida.set(`${nome}/index.html`, pagina({
            url: `/${nome}`,
            titulo: p.meta.titulo,
            descricao: p.meta.descricao ?? p.meta.titulo,
            imagem: p.meta.imagem,
            imagemAlt: p.meta.imagem_alt,
            conteudo: p.corpo,
        }));
    }

    // Escreve tudo do zero.
    fs.rmSync(DIST, { recursive: true, force: true });
    fs.cpSync(PUBLIC, DIST, { recursive: true, filter: (f) => path.basename(f) !== '.DS_Store' });

    // Arquivos binários versionados em base64 (ex.: o PDF do caderninho,
    // public/caderninho-2027.pdf.b64) são decodificados para o dist sem o
    // sufixo .b64. Para atualizar, rode caderno/gerar-pdf-site.sh.
    const decodificar = (pasta) => {
        for (const e of fs.readdirSync(pasta, { withFileTypes: true })) {
            const caminho = path.join(pasta, e.name);
            if (e.isDirectory()) decodificar(caminho);
            else if (e.name.endsWith('.b64')) {
                const destino = caminho.slice(0, -'.b64'.length);
                if (!fs.existsSync(destino)) {
                    fs.writeFileSync(destino, Buffer.from(fs.readFileSync(caminho, 'utf8'), 'base64'));
                }
                fs.rmSync(caminho);
            }
        }
    };
    decodificar(DIST);
    for (const [rel, html] of saida) {
        const destino = path.join(DIST, rel);
        if (fs.existsSync(destino)) throw new Error(`dist/${rel} existe em public/ e também é gerado`);
        fs.mkdirSync(path.dirname(destino), { recursive: true });
        fs.writeFileSync(destino, html);
    }
    return saida.size;
}

// --- servidor local ---

const TIPOS = {
    '.html': 'text/html; charset=utf-8', '.css': 'text/css; charset=utf-8',
    '.jpg': 'image/jpeg', '.jpeg': 'image/jpeg', '.png': 'image/png', '.svg': 'image/svg+xml',
    '.ics': 'text/calendar; charset=utf-8', '.csv': 'text/csv; charset=utf-8',
    '.md': 'text/markdown; charset=utf-8', '.ico': 'image/x-icon',
};

function servir(porta) {
    http.createServer((req, res) => {
        let caminho = decodeURIComponent(new URL(req.url, 'http://x').pathname);
        if (caminho === '/' || caminho.endsWith('/') || !path.extname(caminho) || caminho.endsWith('.html')) {
            try {
                gerar();
            } catch (e) {
                res.writeHead(500, { 'content-type': 'text/plain; charset=utf-8' });
                return res.end(`Erro ao gerar o site:\n\n${e.stack}`);
            }
        }
        let arquivo = path.join(DIST, path.normalize(caminho));
        if (!arquivo.startsWith(DIST)) return res.writeHead(403).end();
        // Como na Vercel: /sobre e /sobre/ servem sobre/index.html.
        if (fs.existsSync(arquivo) && fs.statSync(arquivo).isDirectory()) arquivo = path.join(arquivo, 'index.html');
        if (!fs.existsSync(arquivo)) {
            res.writeHead(404, { 'content-type': 'text/plain; charset=utf-8' });
            return res.end('404');
        }
        res.writeHead(200, { 'content-type': TIPOS[path.extname(arquivo)] ?? 'application/octet-stream' });
        fs.createReadStream(arquivo).pipe(res);
    }).listen(porta, () => console.log(`Servindo dist/ em http://localhost:${porta}`));
}

const n = gerar();
console.log(`${n} páginas geradas em dist/`);
if (process.argv.includes('--serve')) servir(Number(process.env.PORT) || 3000);
