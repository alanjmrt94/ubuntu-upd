# ubuntu-upd

<small>by [alanjmrt94](https://github.com/alanjmrt94) · Launchpad: [~alanjmrt94](https://launchpad.net/~alanjmrt94) · PPA: [ubuntu-tools](https://launchpad.net/~alanjmrt94/+archive/ubuntu/ubuntu-tools) · umbrella: [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools) · <a href="README-es.md">Leer en Español</a></small>

System updater: detects installed plugins (APT, Flatpak, Snap, firmware, rustup, uv, cargo, npm, pnpm, nvm, pipx, Spicetify) and skips missing ones. The UI follows the system language (English/Spanish).

**Version:** 0.3.2 — published on the Ubuntu PPA. Part of the [ubuntu-tools](https://github.com/alanjmrt94/ubuntu-tools) umbrella.

## Commands

| Canonical | Aliases (if free and enabled) |
|-----------|-------------------------------|
| `ubuntu-upd` | `upd`; `update` only if `ENABLE_UPDATE_ALIAS=1` |

Disable aliases in `/etc/ubuntu-upd/aliases` or `~/.config/ubuntu-upd/aliases`:

```
ENABLE_SHORT_ALIAS=0
ENABLE_UPDATE_ALIAS=0
```

Without arguments it prints a short intro with the current version, explains the list, shows the **current configuration**, then asks `Start the update? [y/N/m]`. Enter cancels. `m` or `ubuntu-upd config` lets you choose plugins and whether to ask before mutating actions. Choices are saved in `~/.config/ubuntu-upd/config`.

In the list, `yes` means enabled and detected; `ignored (not detected)` means enabled but not installed (skipped); `no` means turned off in the config, whether installed or not. If mutating actions ask for confirmation, `a` / `always` saves that this prompt should not appear again. At the end, under the counts, it lists what was skipped or failed and why. Override language with `UI_LANG=es|en|auto` in that config file.

## What it updates

- APT (update, upgrade, autoremove, residual purge, clean)
- Flatpak
- Snap
- Firmware (`fwupd`)
- rustup / uv / cargo / npm / pnpm / pipx if present
- nvm: reports the current version only; it does not switch Node
- Spicetify CLI + Marketplace when Spotify is installed
- `status`, `config` and `--dry-run`

Does **not** do automatic mainline kernels or GNOME extensions.

## Install (from source)

```bash
sudo make install
```

Install from the PPA:

```bash
sudo add-apt-repository ppa:alanjmrt94/ubuntu-tools
sudo apt update
sudo apt install ubuntu-upd
```

## Donations

If this tool helps you, you can support the work here:

[https://cafecito.app/alanjmrt94](https://cafecito.app/alanjmrt94)

## Changelog

All versions, changes and fixes: **[CHANGELOG.md](CHANGELOG.md)**. Spanish notes: [CHANGELOG-es.md](CHANGELOG-es.md).

## License

[MIT](LICENSE)
