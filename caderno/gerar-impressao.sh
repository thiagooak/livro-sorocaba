#!/bin/sh
# Gera os PDFs do modo `caderninhos` (ou `aparente`) separados, para
# impressoras sem frente e verso automático: a capa e, para cada
# caderninho, um PDF com a frente das folhas e outro com o verso.
#   ./gerar-impressao.sh            (os PDFs vão para impressao/)
#   ./gerar-impressao.sh aparente
set -e
cd "$(dirname "$0")"
modo="${1:-caderninhos}"
mkdir -p impressao
rm -f impressao/*.pdf

typst compile --input modo="$modo" --input parte=capa \
  caderno.typ impressao/0-capa.pdf

n=$(typst eval "query(<caderninhos>).first().value" --in caderno.typ)
for i in $(seq 1 "$n"); do
  for lado in frente verso; do
    typst compile --input modo="$modo" --input parte="$i" --input lado="$lado" \
      caderno.typ "impressao/$i-caderninho-$i-$lado.pdf"
  done
done

ls impressao
