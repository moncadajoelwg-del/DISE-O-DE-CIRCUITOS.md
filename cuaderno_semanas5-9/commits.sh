#!/usr/bin/env bash
# Ejecutar desde la raíz de tu clon, después de copiar el contenido de repo/.
# Los commits quedan con la fecha real en que los ejecutas.
set -euo pipefail
git rev-parse --is-inside-work-tree >/dev/null

git add docs/semana-04.md docs/semana-05.md
git commit -m "Semana 5: selección y codificación de datos"
git add docs/semana-07.md
git commit -m "Semana 7: latches y señal de reloj"
git add docs/semana-08.md
git commit -m "Semana 8: flip-flops"
git add docs/semana-09.md README.md
git commit -m "Semana 9: máquinas de estados e índice"

git log --date=iso --pretty="%h %ad %s" -4
echo "Revisa y luego ejecuta: git push"
