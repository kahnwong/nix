# Misc

## Systems

### File Browser

HEIC no preview on Ubuntu 26 Fix

```bash
sudo apt-get install libheif-plugin-libde265
```

## Asahi Linux

Run this, otherwise shutdown hangs on `dnf5daemon`.

```bash
gsettings set org.gnome.software allow-updates false
```

## Apps

### Clyp

Clear with `rm ~/.local/share/bio.murat.clyp/clyp.db`. Need to run once in a while.

### Ntfyr

- Set to start in background
