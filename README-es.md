# ubuntu-upd

<small>por [alanjmrt94](https://github.com/alanjmrt94) · Launchpad: [~alanjmrt94](https://launchpad.net/~alanjmrt94) · PPA: [ubuntu-tools](https://launchpad.net/~alanjmrt94/+archive/ubuntu/ubuntu-tools) · paraguas: [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools) · <a href="README.md">Read in English</a></small>

Actualizador del sistema: detecta plugins instalados (APT, Flatpak, Snap, firmware, rustup, uv, cargo, npm, pnpm, nvm, pipx, Spicetify) y omite los que no están. La interfaz sigue el idioma del sistema (español/inglés).

**Versión:** 0.3.2 — publicado en el PPA de Ubuntu. Forma parte del paraguas [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools).

## Comandos

| Canónico | Alias (si están libres y habilitados) |
|----------|----------------------------------------|
| `ubuntu-upd` | `upd`; `update` solo si `ENABLE_UPDATE_ALIAS=1` |

Para desactivar aliases, en `/etc/ubuntu-upd/aliases` o `~/.config/ubuntu-upd/aliases`:

```
ENABLE_SHORT_ALIAS=0
ENABLE_UPDATE_ALIAS=0
```

Sin argumentos muestra una intro con la versión, explica el listado, presenta la **configuración actual** y pregunta `¿Iniciar la actualización? [s/N/m]`. Enter cancela. Con `m` o `ubuntu-upd config` elegís plugins y si pedir confirmación antes de las acciones que mutan el sistema. Eso queda en `~/.config/ubuntu-upd/config`.

En el listado, `sí` es habilitado y detectado; `ignorado (no detectado)` es habilitado pero no instalado (se omite); `no` es apagado en la config, esté o no instalado. Si las acciones que mutan piden confirmación, `a` / `siempre` guarda que no se vuelva a preguntar. Al terminar, debajo de los conteos, lista qué se omitió o falló y por qué. El idioma se puede forzar con `UI_LANG=es|en|auto` en ese archivo.

## Qué actualiza

- APT (update, upgrade, autoremove, purga de residuales, clean)
- Flatpak
- Snap
- Firmware (`fwupd`)
- rustup / uv / cargo / npm / pnpm / pipx si están instalados
- nvm: solo informa la versión actual; no cambia de Node
- Spicetify CLI + Marketplace (ambos instaladores) si hay Spotify
- `status`, `config` y `--dry-run`

**No** incluye kernels mainline automáticos ni extensiones de GNOME.

## Instalar (desde fuente)

```bash
sudo make install
```

Instalar desde el PPA:

```bash
sudo add-apt-repository ppa:alanjmrt94/ubuntu-tools
sudo apt update
sudo apt install ubuntu-upd
```

## Donaciones

Si esta herramienta te sirve, podés apoyar el trabajo acá:

[https://cafecito.app/alanjmrt94](https://cafecito.app/alanjmrt94)

## Novedades

Todas las versiones, cambios y correcciones: **[CHANGELOG-es.md](CHANGELOG-es.md)**. Inglés: [CHANGELOG.md](CHANGELOG.md).

## Licencia

[MIT](LICENSE)
