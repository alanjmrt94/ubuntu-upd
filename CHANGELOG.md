# Changelog

Spanish notes: [CHANGELOG-es.md](CHANGELOG-es.md).

## 0.3.2 — 2026-12-30

- Startup: short intro, version, listing legend and “Current configuration” title.
- The initial prompt becomes `s/N/m` (Enter cancels; `m` modifies).
- Listing: `ignored (not detected)` if enabled but not installed; `no` if turned off in the config.
- Mutation confirmation: `a` / `always` / `siempre` stores `CONFIRM_MUTATE=0`.
- At the end, under the counts, a short list of skipped and failed items with the reason.
- Residual `apt purge` uses argv, with no word-split.
- User config is `0700` / `0600`.
- Marketplace and Spicetify zip/tar extraction rejects zip-slip.
- Man pages in English and Spanish. Published on the `ubuntu-tools` PPA.
- Next local packaging: `debhelper-compat` 13 by default and 12 only on the Focal source (`0.3.2-2`). Not uploaded yet.
- Release notes: English in `CHANGELOG.md`, Spanish in `CHANGELOG-es.md`.

## 0.3.1 — 2026-12-29

- `set -euo pipefail`.
- Spotify version comes from dpkg / flatpak info / snap list, without launching the client.
- GitHub `tag_name` is read with Python, not `sed`.
- If `cargo-update` is missing, the plugin is skipped (not OK).
- `curl`, `ca-certificates` and `python3` move to Depends (Spicetify / API).
- The `update` alias stays off by default (`ENABLE_UPDATE_ALIAS=0`).
- nvm still does not change the Node version on purpose.

## 0.3.0 — 2026-12-28

- Initial prompt `S/n/m`: update, cancel or modify.
- `ubuntu-upd config` and persistent plugin/confirmation config.
- Status: `no (not detected)` if the plugin is not installed.
- UI in Spanish/English according to the system language.

## 0.2.0 — 2026-12-28

- Detected plugins; skip if they are not installed.
- `--dry-run`, `--yes` and `status`.
- Spicetify: CLI + Marketplace from pinned releases, with GitHub sha256 digest. No `curl | sh`.
- Toolchains: cargo, npm, pnpm, nvm, pipx.
- The `.deb` installs aliases.

## 0.1.0 — 2026-12-24

- Rename from `upd` to `ubuntu-upd`.
- Configurable aliases `upd` and `update`.
- First working version.
