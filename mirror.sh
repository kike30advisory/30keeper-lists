#!/usr/bin/env bash
# Copia de seguridad diaria de las listas de 30 Keeper.
# Descarga cada lista de su fuente original y la guarda en lists/<id>.txt
# solo si es válida: al menos 100 dominios y no menos de la mitad que la
# copia anterior (protege de descargas cortadas o listas vaciadas). Si una
# fuente falla, se conserva la copia anterior de esa lista.
set -uo pipefail
cd "$(dirname "$0")"
mkdir -p lists
count() { grep -cvE '^[[:space:]]*(#|!|$)' "$1" 2>/dev/null || echo 0; }

failed=0
echo '{' > meta.tmp
first=1
while read -r id url; do
  [[ -z "$id" || "$id" == \#* ]] && continue
  tmp="$(mktemp)"
  status="ok"
  if curl -fsSL --retry 3 --retry-delay 10 --max-time 300 -A "30Keeper-mirror" "$url" -o "$tmp"; then
    n=$(count "$tmp"); prev=$(count "lists/$id.txt")
    if (( n < 100 )); then
      status="vacía o dañada ($n dominios): se conserva la anterior"; failed=1
    elif (( prev > 0 && n < prev / 2 )); then
      status="demasiado corta ($n frente a $prev): se conserva la anterior"; failed=1
    else
      mv "$tmp" "lists/$id.txt"
    fi
  else
    status="fuente no disponible: se conserva la anterior"; failed=1
  fi
  rm -f "$tmp"
  n=$(count "lists/$id.txt")
  sha=$( [[ -f "lists/$id.txt" ]] && sha256sum "lists/$id.txt" | cut -d' ' -f1 || echo "" )
  printf '   %-9s %8s dominios  %s\n' "$id" "$n" "$status"
  (( first )) || echo ',' >> meta.tmp
  first=0
  printf '  "%s": {"domains": %s, "sha256": "%s", "source": "%s", "status": "%s"}' "$id" "$n" "$sha" "$url" "$status" >> meta.tmp
done < sources.txt
printf ',\n  "date": "%s"\n}\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" >> meta.tmp
mv meta.tmp lists/meta.json
exit 0  # un fallo parcial no debe impedir guardar el resto (queda en meta.json)
