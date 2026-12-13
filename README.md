# dotfiles

One folder per app, symlinked into place by [dotbot](https://github.com/anishathalye/dotbot).

```sh
git clone --recursive git@github.com:matt-smi/dotfiles.git ~/projects/dotfiles
~/projects/dotfiles/install
```

Clone with `--recursive`: dotbot is a git submodule, so a plain clone leaves
`dotbot/` empty. If you forgot, `./install` fetches it for you, or run
`git submodule update --init --recursive`.

* `install.conf.yaml`: links for every machine
* `linux.conf.yaml`: Linux-only links (hypr, rofi, waybar, desktop entries)
* `macos.conf.yaml`: macOS-only links (aerospace)

To add a config, put it in its own folder, add a line to the right `*.conf.yaml`,
and re-run `./install`. It's safe to re-run; `./install -n` does a dry run.

## Wallpaper colors

`set-wall <image>` sets the wallpaper and recolors Ghostty
(plus tmux, Neovim, btop, GTK apps (Thunar, pavucontrol), Waybar, Dunst, Rofi and Hyprland's window borders) to match, using [matugen](https://github.com/InioX/matugen).

* Arch: `sudo pacman -S matugen adw-gtk-theme`
* macOS: `brew install rust && cargo install matugen`

Templates are in `theming/`. Generated colors go to
`~/.local/state/wallpaper-theme/` (btop's to `~/.config/btop/themes/`), so changing wallpaper never dirties the repo.
To use it in btop, pick the `matugen` theme once (Esc, then Options).
On macOS, press cmd+shift+, in Ghostty afterwards to load the colors.

