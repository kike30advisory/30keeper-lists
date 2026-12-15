# 30keeper-lists — copia de seguridad de las listas de 30 Keeper

Copia diaria de las listas de dominios que usa [30 Keeper](https://30advisory.com), el filtro web gratuito de 30 Advisory.

## Para qué sirve

30 Keeper descarga sus listas de las fuentes originales (HaGeZi y la Universidad de Toulouse Capitole). Si una fuente no responde o entrega una lista dañada, 30 Keeper usa esta copia, y si tampoco hay conexión con GitHub, las listas incluidas en el instalador.

```
fuente original  →  esta copia (30advisory/30keeper-lists)  →  listas incluidas en el instalador
```

## Cómo funciona

- Todos los días a las 03:17 UTC, GitHub Actions ejecuta `mirror.sh`. También puede lanzarse a mano en **Actions > copia-diaria-listas > Run workflow**.
- Cada lista se guarda en `lists/<id>.txt` **solo si es válida**: al menos 100 dominios y no menos de la mitad que la copia anterior. Si una fuente falla, se conserva la copia anterior y queda anotado en `lists/meta.json`.
- La rama `main` tiene solo la copia más reciente (un único commit, para que el repositorio no crezca). Las copias de los **últimos 30 días** están en **Releases**, cada una con un `.tar.gz` de todas las listas.

| id | Categoría | Fuente |
| --- | --- | --- |
| adult | Pornografía | HaGeZi nsfw |
| gambling | Juegos de azar | HaGeZi gambling |
| social | Redes sociales | HaGeZi social |
| threats | Webs peligrosas | HaGeZi tif.medium |
| dating | Webs de citas | UT1 dating |
| piracy | Descargas piratas | HaGeZi anti.piracy |
| gaming | Videojuegos | UT1 games |
| bypass | Protección contra saltos | HaGeZi doh-vpn-proxy-bypass |

Direcciones que usa 30 Keeper: `https://raw.githubusercontent.com/30advisory/30keeper-lists/main/lists/<id>.txt`

## Licencias

Las listas no son de 30 Advisory: se copian sin modificar y conservan su licencia (ver [NOTICE.md](NOTICE.md)).

- **HaGeZi DNS Blocklists** — GPL-3.0 — https://github.com/hagezi/dns-blocklists
- **UT1 Blacklists**, Université Toulouse Capitole — CC BY-SA 4.0 — https://github.com/olbat/ut1-blacklists
