# Changelog

Notas en inglés: [CHANGELOG.md](CHANGELOG.md).

## 0.3.2 — 2026-12-30

- Arranque: intro breve, versión, leyenda del listado y título «Configuración actual».
- El prompt inicial pasa a `s/N/m` (Enter cancela; `m` modifica).
- Listado: `ignorado (no detectado)` si está habilitado pero no instalado; `no` si está apagado en la config.
- Confirmación de mutación: `a` / `always` / `siempre` guarda `CONFIRM_MUTATE=0`.
- Al final, debajo de los conteos, lista breve de omitidos y fallidos con el motivo.
- `apt purge` de residuales usa argv, sin word-split.
- La config de usuario queda `0700` / `0600`.
- Extracción de zip/tar de Marketplace y Spicetify rechaza zip-slip.
- Man pages en inglés y español. Publicado en el PPA `ubuntu-tools`.
- Empaquetado local siguiente: `debhelper-compat` 13 por defecto y 12 solo en el source de Focal (`0.3.2-2`). Todavía no subido.
- Notas de versión: inglés en `CHANGELOG.md`, español en `CHANGELOG-es.md`.

## 0.3.1 — 2026-12-29

- `set -euo pipefail`.
- La versión de Spotify sale de dpkg / flatpak info / snap list, sin lanzar el cliente.
- GitHub `tag_name` se lee con Python, no con `sed`.
- Si falta `cargo-update`, el plugin queda omitido (no OK).
- `curl`, `ca-certificates` y `python3` pasan a Depends (Spicetify / API).
- El alias `update` queda desactivado por defecto (`ENABLE_UPDATE_ALIAS=0`).
- nvm sigue sin cambiar de versión Node a propósito.

## 0.3.0 — 2026-12-28

- Prompt inicial `S/n/m`: actualizar, cancelar o modificar.
- `ubuntu-upd config` y config persistente de plugins/confirmaciones.
- Estado: `no (no detectado)` si el plugin no está instalado.
- UI en español/inglés según el idioma del sistema.

## 0.2.0 — 2026-12-28

- Plugins detectados; skip si no están instalados.
- `--dry-run`, `--yes` y `status`.
- Spicetify: CLI + Marketplace desde releases pineados, con digest sha256 de GitHub. Sin `curl | sh`.
- Toolchains: cargo, npm, pnpm, nvm, pipx.
- El `.deb` instala aliases.

## 0.1.0 — 2026-12-24

- Renombre de `upd` a `ubuntu-upd`.
- Alias configurables `upd` y `update`.
- Primera versión de trabajo.
