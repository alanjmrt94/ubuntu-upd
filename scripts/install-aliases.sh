#!/usr/bin/env bash
# Instala o quita aliases de un paquete ubuntu-{x} sin pisar comandos ajenos.
# Uso:
#   install-aliases.sh install --prefix DIR --package NAME --canonical PATH --aliases "a b"
#   install-aliases.sh remove  --prefix DIR --package NAME --canonical PATH --aliases "a b"
set -euo pipefail

action="${1:-}"
shift || true

PREFIX=""
PACKAGE=""
CANONICAL=""
ALIASES=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --prefix) PREFIX="$2"; shift 2 ;;
    --package) PACKAGE="$2"; shift 2 ;;
    --canonical) CANONICAL="$2"; shift 2 ;;
    --aliases) ALIASES="$2"; shift 2 ;;
    *) echo "Opción desconocida: $1" >&2; exit 1 ;;
  esac
done

if [[ -z "$action" || -z "$PREFIX" || -z "$PACKAGE" || -z "$CANONICAL" ]]; then
  echo "Uso: $0 install|remove --prefix DIR --package NAME --canonical PATH --aliases \"a b\"" >&2
  exit 1
fi

load_flag() {
  local key="$1" default="$2"
  local user_cfg="${XDG_CONFIG_HOME:-$HOME/.config}/$PACKAGE/aliases"
  local sys_cfg="/etc/$PACKAGE/aliases"
  local file=""
  [[ -f "$user_cfg" ]] && file="$user_cfg"
  [[ -z "$file" && -f "$sys_cfg" ]] && file="$sys_cfg"
  if [[ -n "$file" ]]; then
    local val
    val="$(awk -F= -v k="$key" '$1==k { print $2; exit }' "$file" | tr -d '[:space:]')"
    if [[ -n "$val" ]]; then
      printf '%s\n' "$val"
      return 0
    fi
  fi
  printf '%s\n' "$default"
}

alias_enabled() {
  local alias="$1"
  local short="${PACKAGE#ubuntu-}"
  if [[ "$alias" == "$short" ]]; then
    [[ "$(load_flag ENABLE_SHORT_ALIAS 1)" == "1" ]]
    return
  fi
  if [[ "$PACKAGE" == "ubuntu-upd" && "$alias" == "update" ]]; then
    [[ "$(load_flag ENABLE_UPDATE_ALIAS 0)" == "1" ]]
    return
  fi
  return 0
}

ours_alias() {
  local path="$1"
  [[ -L "$path" ]] || return 1
  local target
  target="$(readlink "$path")"
  [[ "$target" == "$CANONICAL" || "$target" == "$(basename "$CANONICAL")" ]]
}

bindir="$PREFIX/bin"
mkdir -p "$bindir"

for alias in $ALIASES; do
  dest="$bindir/$alias"
  case "$action" in
    install)
      if ! alias_enabled "$alias"; then
        echo "Alias $alias deshabilitado por configuración; se omite"
        continue
      fi
      if [[ -e "$dest" || -L "$dest" ]]; then
        if ours_alias "$dest"; then
          ln -sfn "$(basename "$CANONICAL")" "$dest"
          echo "Alias $alias actualizado -> $(basename "$CANONICAL")"
        else
          echo "AVISO: no se crea alias $alias; ya existe $dest y no pertenece a $PACKAGE" >&2
        fi
        continue
      fi
      ln -s "$(basename "$CANONICAL")" "$dest"
      echo "Alias $alias -> $(basename "$CANONICAL")"
      ;;
    remove)
      if ours_alias "$dest"; then
        rm -f "$dest"
        echo "Alias $alias eliminado"
      fi
      ;;
    *)
      echo "Acción desconocida: $action" >&2
      exit 1
      ;;
  esac
done
