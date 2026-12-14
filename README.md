# Dotfiles

I mainly use this repo on *nix.

## My environment

* Terminal Emulator
  * `macOS`: Terminal.app
  * `Linux`: xfce4-terminal
* Shell: fish
* Editor: VSCodium with Codex
* Python management: uv + ruff + ty
* Java management: Gradle

## Setup

Requires GNU Stow and GNU findutils.

```sh
xargs -a stow_targets.txt stow
bash setup_codium.bash
```

### Disable unused keys on Linux

#### Desktop

On Ubuntu 20.04--24.04, add the PPA first:

```sh
sudo add-apt-repository ppa:keyd-team/ppa
sudo apt update
```

```sh
sudo apt install keyd
sudo install -Dm644 keyd/default.conf /etc/keyd/default.conf
sudo systemctl enable --now keyd
```

## Third-party notices

* [\[Lucario By Raphael Amorim\]](https://github.com/raphamorim/lucario)
  * LICENSE: [\[MIT License\]](https://github.com/raphamorim/lucario/blob/main/LICENSE)
  * xfce/.local/share/xfce4/terminal/colorschemes/lucario.theme

* [\[Intel One Mono\]](https://github.com/intel/intel-one-mono/)
  * LICENSE: [\[SIL OFL Ver. 1.1\]](./fonts/.local/share/fonts/IntelOneMono/OFL.txt)
  * fonts/.local/share/fonts/IntelOneMono

* <https://github.com/github/gitignore>
  * LICENSE: [\[CC0\]](https://github.com/github/gitignore/blob/main/LICENSE)
  * git/.config/git/ignore
