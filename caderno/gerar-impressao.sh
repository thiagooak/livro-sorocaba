#!/bin/sh
# Gera os PDFs do modo `caderninhos` separados, para impressoras sem
# frente e verso automático: a capa e, para cada caderninho, um PDF com
# a frente das folhas e outro com o verso.
#   ./gerar-impressao.sh            (os PDFs vão para impressao/)
set -e
cd "$(dirname "$0")"
mkdir -p impressao
rm -f impressao/*.pdf

typst compile --input modo=caderninhos --input parte=capa \
  caderno.typ impressao/0-capa.pdf

n=$(typst eval "query(<caderninhos>).first().value" --in caderno.typ)
for i in $(seq 1 "$n"); do
  for lado in frente verso; do
    typst compile --input modo=caderninhos --input parte="$i" --input lado="$lado" \
      caderno.typ "impressao/$i-caderninho-$i-$lado.pdf"
  done
done

ls impressao
