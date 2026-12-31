# Ubuntu

`ubuntu-upd` usa `sudo` para APT, Flatpak, Snap y firmware. Los alias `upd` y `update` se instalan solo si esos nombres están libres.

La config de usuario vive en `~/.config/ubuntu-upd/config`. Los defaults del paquete están en `/etc/ubuntu-upd/config`.

El source de Focal se arma con `debhelper-compat` 12; Jammy y posteriores usan 13. El arreglo local todavía no está subido al PPA.
