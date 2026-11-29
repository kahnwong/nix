# Misc

## Systems

### File Browser

HEIC no preview on Ubuntu 26 Fix

```bash
sudo apt-get install libheif-plugin-libde265
```

### Fonts

You don't need this for Ghostty, but intellij terminal needs this to render glyphs properly.

- For nerd fonts, download fonts from [here](https://github.com/ryanoasis/nerd-fonts/releases), put them in
  `~/.local/share/fonts` (or `~/.fonts`) then run `fc-cache -fv`.
- Fix Thai fonts: `sudo apt install fonts-thai-tlwg -y`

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
