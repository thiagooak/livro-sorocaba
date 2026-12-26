#!/bin/sh
# Gera o PDF do caderninho (versão aparente, imposto para gráfica) e
# atualiza a cópia em base64 que o site serve em /caderninho-2027.pdf.
# Rode a partir da pasta caderno/, com o Typst instalado.
set -eu
cd "$(dirname "$0")"
typst compile --input modo=aparente caderno.typ caderninho-2027.pdf
base64 < caderninho-2027.pdf | tr -d '\n' | fold -w 76 > ../public/caderninho-2027.pdf.b64
echo "public/caderninho-2027.pdf.b64 atualizado"
