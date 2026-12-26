# My Config
This is my `~/.config` directory for all the things I will want to move across distros and computers.
It probably isn't fully encompasing, but should handle most of the things I want

## Install Dotfiles
```sh
# Retrieve files
git clone --recurse-submodules https://github.com/ThatOneShortGuy/dotfiles.git ~/dotfiles/
```

### Copy existing dotfiles in (optional)
```sh
cp -r ~/.config/. ~/dotfiles/
mv ~/.config ~/.config.temp
```

```sh
mv ~/dotfiles ~/.config
```

## Install Programs
```sh
# Installing paru
sudo pacman -Sy --needed git base-devel && git clone https://aur.archlinux.org/paru.git && cd paru && makepkg -si && cd ..

# Brave and Hypremoji
paru -Sy brave-bin hypremoji lazygit

# Pacman apps
paru -Sy --noconfirm cliphist hyprshot pyenv fzf nvm hyprpicker \
    hyprlock hyprpaper hypridle brightnessctl qt5-wayland qt6-wayland \
    wireplumber xdg-desktop-portal-hyprland neovide btop \
    rofi thunar pavucontrol ffmpeg fastfetch noto-fonts-emoji \
    noto-fonts-cjk hypruler-bin grim slurp tesseract \
    tesseract-data-eng tree-sitter-cli less impala wlctl-bin satty \
    hyprmoncfg

# Rustup
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Starship (pretty terminal)
curl -sS https://starship.rs/install.sh | sh

# Zoxide
curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh

# Enable hyprmoncfg daemon
systemctl --user enable --now hyprmoncfgd.service
```

## Use .bashrc
```sh
rm ~/.bashrc && ln ~/.config/.bashrc ~/.bashrc
```

## Use Claude Code settings
Claude Code reads its settings from `~/.claude`, so symlink the tracked files there.
The notification hooks in `settings.json` need `notify-send` (libnotify) and `jq`.
```sh
mkdir -p ~/.claude
ln -sf ~/.config/claude/settings.json ~/.claude/settings.json
ln -sf ~/.config/claude/keybindings.json ~/.claude/keybindings.json
```


## TODOs
- [ ] Write up what commands were used to install the things
- [ ] Make an install script that handles all the specific programs

