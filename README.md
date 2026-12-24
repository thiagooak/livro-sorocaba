# Clube do Livro Desconectado

Site estático gerado por `build.mjs`, sem dependências (só Node 18+).

```bash
node build.mjs           # gera o site em dist/
node build.mjs --serve   # gera e serve em http://localhost:3000 (refaz a cada página aberta)
```

Na Vercel, `vercel.json` já configura o build (`node build.mjs`) e a pasta de saída (`dist`).

## Onde fica cada coisa

| Arquivo                         | Vira                                            |
| ------------------------------- | ----------------------------------------------- |
| `src/livros/*.html`             | o livro mais recente vai para `/`, os outros para `/anteriores` |
| `src/proximos.txt`              | a lista "Próximos Livros" na `/` (só os que vêm depois do livro atual) |
| `src/coluninha/AAAA-MM-DD.html` | `/coluninha/AAAA-MM-DD.html` e a lista em `/coluninha` |
| `src/paginas/sobre.html`        | `/sobre`                                        |
| `src/layout.html`               | `<head>` e menu de todas as páginas             |
| `public/`                       | copiado como está (`img/`, `style.css`, `clube-do-livro.ics`, ...) |

Cada arquivo em `src/` começa com um cabeçalho `chave: valor` entre `---` e depois vem o texto em HTML.

## Livro novo do mês

1. Coloque a capa em `public/img/` (e, se quiser, uma versão maior para prévia de link).
2. Crie `src/livros/AAAA-MM-DD-nome.html` com a data do encontro:

   ```
   ---
   titulo: O livro do verão
   autor: Tove Jansson
   creditos: Escrito por Tove Jansson. Traduzido por Luciano Dutra
   pais: Finlândia
   data: 2027-01-28
   capa: /img/livro-verao.jpg
   capa_og: /img/livro-verao-og.jpg
   capa_alt: Capa do livro O livro do verão, de Tove Jansson
   resumo: Frase curta para a prévia do link.
   preco: R$ 60,00
   loja: Amazon
   link: https://www.amazon.com.br/...
   ---
   <p>Sinopse...</p>
   ```

   Opcionais: `hora` (padrão `19h`), `local` (padrão `Bretão`) ou `encontro` para escrever a frase inteira.
3. O livro anterior vai sozinho para `/anteriores`. Troque a sinopse dele pela sua resenha.
   O livro novo também sai sozinho da lista de próximos livros, porque ela só mostra
   o que tem data depois do livro atual. Para mudar a lista, edite `src/proximos.txt`.
4. Se mudar o calendário, edite `public/clube-do-livro.ics`.

## Coluninha nova

Crie `src/coluninha/AAAA-MM-DD.html`:

```
---
titulo: Desconforto
data: 2026-08-29
descricao: Frase para a prévia do link.
---
<p>Texto...</p>
```

O nome do arquivo é o endereço da página, então não renomeie colunas já publicadas.
