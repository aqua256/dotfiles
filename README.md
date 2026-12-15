# Dotfiles

Personal dotfiles for macOS & Linux, paired with [aqua256/bootstrap](https://github.com/aqua256/bootstrap).

## Included Configurations

- **Zsh** (`zsh/.zprofile`, `zsh/.zshrc`): Homebrew environment, deduplicated `PATH`, persistent shared history, Zinit plugins (`zsh-completions`, `OMZL::git.zsh`, `OMZP::git`, `fzf-tab`, `zsh-autosuggestions`, `fast-syntax-highlighting`), `bat`/`eza` aliases, cached `compinit`, and activation for `mise`, `fzf`, `zoxide`, and `starship`. Machine-specific overrides can be placed in `~/.zshrc.local`.
- **Git** (`git/.gitconfig`): Default `main` branch, SSH commit signing (`~/.ssh/id_ed25519.pub`), `git lg` graph alias, and HTTP buffer tuning. Machine-specific overrides can be placed in `~/.gitconfig.local`.
- **Mise** (`config/mise/config.toml`): Global language toolchains (`go`, `node` LTS, `pnpm`, `rust`).
- **Ghostty** (`config/ghostty/config`): `UbuntuMono Nerd Font` terminal typography.
- **Zed** (`config/zed/settings.json`): Catppuccin theme, Helix mode, `UbuntuMono Nerd Font`, and telemetry/AI disabled.

## Install

```bash
git clone https://github.com/aqua256/dotfiles.git ~/git/dotfiles
~/git/dotfiles/install.sh
```

The installer is idempotent: existing regular files are backed up with a `.bak` suffix before symlinking, Zinit is cloned if missing, and `mise install` provisions the declared toolchains automatically.
