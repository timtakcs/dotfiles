# dotfiles

Configs for:

- [WezTerm](https://wezfurlong.org/wezterm/): `wezterm/wezterm.lua`
- [AeroSpace](https://github.com/nikitabobko/AeroSpace): `aerospace/aerospace.toml`

## Install on a new machine

```sh
gh auth login            # repo is private
gh repo clone timtakcs/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` symlinks `~/.config/wezterm` and `~/.config/aerospace` to this repo
(existing folders are backed up as `*.bak.<timestamp>`). Since they're symlinks,
`git pull` in `~/dotfiles` updates the live config.
