# dots

My personal Linux desktop configs (Hyprland + kitty + zsh + Neovim + theme setup).

Managed with [GNU Stow](https://www.gnu.org/software/stow/): the files in
`home/` are the real files, and Stow symlinks them into `$HOME`.

## What's included

| Path | Tool |
|---|---|
| `home/.zshrc` | zsh (aliases, prompt, PATH) |
| `home/.config/zsh/` | zsh colors, agnoster theme |
| `home/.config/hypr/` | Hyprland, hyprlock, hyprpaper, hyprshot |
| `home/.config/kitty/` | kitty terminal |
| `home/.config/nvim/` | Neovim (lazy.nvim) |
| `home/.config/cava/` | cava config + themes |
| `home/.config/zathura/` | zathura |
| `home/.config/fastfetch/` | fastfetch |
| `home/.config/theme/` | palette + `generate.sh` (generates colors for several apps) |

Not included on purpose:
- `.gitconfig` (kept per-machine, repo is public)
- zsh plugins (upstream repos, cloned separately — see below)
- cava `shaders/` (upstream default shaders)
- ChillPill `config.jsonc` (managed by its config app, machine-specific)

The pill bar is a separate app, my fork of ChillPill-Shell — see
[ChillPill shell](#chillpill-shell-my-fork).

## Requirements

- `git`, `stow`
- `zsh`
- Optional for regenerating colors: `jq` (used by `theme/generate.sh`)
- For the pill bar: see the ChillPill section (its `install.sh` installs deps
  on Arch, including `quickshell`)

## Setup on a new machine

```sh
# 1. Install stow (Arch example)
sudo pacman -S stow git zsh

# 2. Clone the repo
git clone https://github.com/charchalis/dots.git ~/Projects/dots

# 3. Back up existing configs that would conflict
mkdir -p ~/Projects/dots-backup
for p in .zshrc .config/zsh .config/hypr .config/kitty .config/nvim \
         .config/cava .config/zathura .config/fastfetch .config/theme; do
  [ -e "$HOME/$p" ] && mv "$HOME/$p" ~/Projects/dots-backup/
done

# 4. Create the symlinks
cd ~/Projects/dots
stow --target="$HOME" home

# 5. Install zsh plugins (not tracked in this repo)
mkdir -p ~/.config/zsh/plugins
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git \
  ~/.config/zsh/plugins/zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-history-substring-search.git \
  ~/.config/zsh/plugins/zsh-history-substring-search

# 6. Set git identity (not in the repo)
git config --global user.name  "Your Name"
git config --global user.email "you@example.com"

# 7. Optional: regenerate app colors from the theme palette
~/.config/theme/generate.sh
```

## ChillPill shell (my fork)

The pill bar is my fork: https://github.com/charchalis/ChillPill-Shell
(branch `my-customizations`). It is installed separately from this repo
because it is a standalone app.

Hyprland autostart runs it from `~/Projects/ChillPill-Shell/dev-launcher.sh`,
so clone it into `~/Projects`:

```sh
# 1. Clone my branch
git clone -b my-customizations https://github.com/charchalis/ChillPill-Shell.git \
  ~/Projects/ChillPill-Shell
cd ~/Projects/ChillPill-Shell

# 2. Install deps + system files (Arch; builds backend, installs
#    chillpill-shell / chillpill-config / chillpill-lock)
sudo ./install.sh

# 3. Build the dev backend used by dev-launcher.sh
cmake -S . -B build-dev -DCMAKE_BUILD_TYPE=Release
cmake --build build-dev -j"$(nproc)"
```

Then `dev-launcher.sh` (run by Hyprland on login) will work.

- Start manually: `~/Projects/ChillPill-Shell/dev-launcher.sh`
- Config GUI: `chillpill-config`
- Lockscreen: `chillpill-lock`
- Config file: `~/.config/chillpill-shell/config.jsonc` (not tracked in
  this repo — it's machine/user specific and managed by the config app)
- Optional extras: `cava`, `awww`, `ttf-jetbrains-mono-nerd`,
  `qt6-imageformats`, and `pip install holidays`
- Alternative to step 3: use the system install and change the autostart line
  in `hypr/modules/autostart.lua` to `hl.exec_cmd("chillpill-shell")`.

To update it later:

```sh
cd ~/Projects/ChillPill-Shell
git pull
sudo ./install.sh
cmake --build build-dev -j"$(nproc)"
```

## Setup on a machine that already has these configs (first migration)

Move the existing files into the repo *before* stowing, otherwise Stow will
refuse to overwrite them:

```sh
cd ~/Projects/dots
mkdir -p home/.config
mv ~/.zshrc home/
for d in zsh hypr kitty nvim cava zathura fastfetch theme; do
  mv ~/.config/"$d" home/.config/
done
stow --target="$HOME" home
```

## Daily use

Edit configs in place as usual — they are the files in `~/Projects/dots`.
Then commit and push from the repo:

```sh
cd ~/Projects/dots
git add -A
git commit -m "describe change"
git push
```

Stow only makes links; it does **not** commit anything automatically.

## Adding or removing configs

- **Inside an already-tracked folder** (e.g. a new file in `~/.config/hypr/`):
  just create it, commit as usual.
- **A brand-new top-level config** (e.g. `~/.config/foo/`):
  move it into `~/Projects/dots/home/.config/foo/`, then run
  `cd ~/Projects/dots && stow --target="$HOME" home` again to link it.
- **Remove links from `$HOME`** (files stay in the repo):
  `cd ~/Projects/dots && stow -D --target="$HOME" home`

## Notes

- Stow creates per-entry symlinks, so `~/.config` itself stays a normal folder.
- To adopt existing real files instead of moving them manually, `stow --adopt`
  works, but check `git diff` afterwards — it overwrites the repo copies.
- Colors in several configs (hypr, kitty, nvim, zsh, zathura) are generated by
  `theme/generate.sh` from `theme/palette.json`. Edit the palette and re-run
  the script instead of editing generated files by hand.
- `theme/themes/*.json` are alternate palettes; copy one over `palette.json`
  and re-run `generate.sh` to switch.
- `hypr/hyprshot.conf` has an absolute `OutputDir` — update it on a new machine.
