# dotfiles

These are the dotfiles for my personal development environment on Fedora.

I spend a considerable amount of time working on software, and I'd rather spend that time actually writing software than remembering how I configured my terminal six months ago. If I need to reinstall Fedora, I want to get back to what I was doing without spending another weekend configuring everything.

That is pretty much the reason this repository exists.

## The environment

| Component | Software |
| --- | --- |
| Operating system | Fedora |
| Desktop environment | GNOME |
| Terminal | Ghostty |
| Shell | Zsh |
| Prompt | Starship |
| Editor | Neovim |
| Terminal multiplexer | Zellij |
| Git interface | Neogit and Lazygit |
| Language server | clangd |
| File search | fzf, fd and ripgrep |
| Directory navigation | zoxide |
| Font | Monaspace Nerd Fonts |
| Icon theme | Papirus Dark |
| Cursor theme | Bibata Modern Classic |
| Color scheme | GitHub Dark Colorblind |
| Configuration management | GNU Stow |

A good portion of this environment is centered around developing [Cloth](https://github.com/iso2t/Cloth), a systems programming language I am working on. That being said, nothing about the environment requires you to write Cloth.

## Installation

This repository is intended for Fedora. Some of the configurations will work on other distributions, but the installation scripts make assumptions about the operating system, package manager, and desktop environment.

Install Git, clone the repository, and run the installer.

```sh
sudo dnf install git

mkdir -p ~/Documents/Projects
cd ~/Documents/Projects

git clone https://github.com/iso2t/dotfiles.git
cd dotfiles

bash install.sh
```

Do not run the installer as root. It will request elevated privileges when it needs them.

To use Zsh as the default shell:

```sh
chsh -s "$(command -v zsh)"
```

Log out and back in once everything has finished.

The installer is intended to install the required packages, link the configuration files, install fonts, build my personal utilities, and restore my GNOME preferences.

A complete installation on a fresh Fedora system has not yet been validated. Package availability and GNOME extension compatibility may vary between releases.

## Managing configurations

The files in `home/` are managed using GNU Stow. Rather than keeping a copy of each configuration in this repository and another copy somewhere in my home directory, Stow creates symbolic links to the files here.

For example, editing `~/.zshrc` also edits `home/.zshrc` in this repository.

This means I don't have to remember to back up my configurations every time I change something. I just need to remember to commit them, which is admittedly another problem entirely.

To preview configuration changes:

```sh
stow-check
```

To apply them:

```sh
stow-apply
```

To remove the symbolic links:

```sh
stow-remove
```

Removing the links does not delete the configuration files in the repository. It also does not automatically restore the configurations that existed before Stow was used.

## Repository structure

```text
dotfiles/
├── desktop/
│   ├── extension-archives/
│   ├── enabled-extensions.txt
│   ├── extensions.dconf
│   ├── favorite-apps.txt
│   ├── interface.dconf
│   ├── keybindings.dconf
│   └── windows.dconf
├── home/
│   ├── .config/
│   │   ├── ghostty/
│   │   ├── lazygit/
│   │   ├── nvim/
│   │   ├── zellij/
│   │   └── starship.toml
│   └── .zshrc
├── scripts/
│   ├── backup-desktop.sh
│   ├── restore-desktop.sh
│   ├── install-extensions.sh
│   ├── install-fonts.sh
│   ├── install-themes.sh
│   └── install-tools.sh
├── .gitignore
├── install.sh
├── packages.txt
└── README.md
```

The `home/` directory contains configurations that can be linked directly into a home directory. Everything else is either used by the installer or managed independently through a script.

## Desktop environment

I use GNOME with a handful of extensions. I've tried other approaches to managing windows, but ultimately I like having a desktop that I can interact with using my mouse without needing to remember a key combination for everything.

The extensions I currently use are:

- Dash to Dock
- Panel Islands
- Just Perfection
- Space Bar
- Vitals
- GNOME Wallpaper Engine
- Fedora Background Logo

GNOME preferences are exported using `dconf`. This includes extension preferences, window management, fonts, themes, keyboard shortcuts, and pinned applications.

To save changes made to the desktop:

```sh
desktop-backup
```

To restore the saved preferences:

```sh
desktop-restore
```

Extensions need to be installed before they can be enabled. Some extensions may also require logging out and back in before GNOME recognizes them.

## Personal utilities

I have a habit of writing my own implementations of things that already exist. There isn't necessarily a good reason for this other than I enjoy writing software and it gives me something interesting to work on.

The installer includes a script for building the following projects:

| Project | Description |
| --- | --- |
| [Cloth](https://github.com/iso2t/Cloth) | The Cloth programming language |
| [Shuttle](https://github.com/iso2t/Cloth/tree/master/Shuttle) | Build tooling for Cloth projects |
| [cls](https://github.com/iso2t/cls) | Clears the terminal |
| [qwer](https://github.com/iso2t/qwer) | Lists directory contents |
| [glc](https://github.com/iso2t/glc) | Counts lines in Git-tracked files |
| [cloth.nvim](https://github.com/iso2t/cloth.nvim) | Cloth syntax highlighting for Neovim, installed separately through the Neovim plugin configuration |

The native utilities are installed into `~/.local/bin`. Existing installations are left alone, and automated source checkouts are kept separate from the repositories I actively develop in.

## Commands

There are a number of aliases and functions in `.zshrc` that exist primarily because I got tired of typing the same commands repeatedly.

### Configuration management

| Command | Description |
| --- | --- |
| `dotfiles` | Opens the dotfiles directory |
| `stow-check` | Previews symbolic link changes |
| `stow-apply` | Applies symbolic links |
| `stow-remove` | Removes symbolic links |
| `desktop-backup` | Exports GNOME preferences |
| `desktop-restore` | Imports GNOME preferences |
| `fonts-install` | Installs Monaspace Nerd Fonts |
| `themes-install` | Installs the cursor theme |
| `extensions-install` | Installs GNOME extensions |
| `tools-install` | Installs my personal utilities |

### General usage

| Command | Description |
| --- | --- |
| `ls` | Lists files using eza |
| `ll` | Detailed directory listing |
| `la` | Detailed listing including hidden files |
| `qq` | Runs `qwer -alh` |
| `preview` | Previews files using bat |
| `tree` | Displays a directory tree |
| `nvf` | Searches for a file and opens it in Neovim |
| `lg` | Opens Lazygit |
| `zj` | Opens Zellij |
| `zjl` | Lists Zellij sessions |
| `zja` | Attaches to a Zellij session |
| `workspace` | Creates or attaches to a named project workspace |
| `make-debug` | Builds a compatible Make project with debugging symbols |

Running `nvim` opens Neovim in its own fullscreen Ghostty window. This is intentional. To open Neovim inside the current terminal instead, use `command nvim`.

## Backups

The installer backs up existing configurations before replacing them with symbolic links.

Configuration backups can be found in:

```text
~/.local/state/dotfiles/backups/
```

The desktop restoration script also exports the existing GNOME configuration before importing the saved preferences.

If something goes wrong, inspect these backups before removing or replacing any files.

Keep the repository in `~/Documents/Projects/dotfiles`. Moving it without updating the symbolic links will break the configuration, and the management aliases expect it to be there.

## What this repository doesn't do

There are some things I don't particularly care to automate.

I use Google Chrome, CLion, and IntelliJ IDEA. Installing those applications myself isn't enough of an inconvenience to warrant maintaining installation scripts for them. The same goes for wallpapers, personal files, credentials, and other things specific to a particular computer.

This repository isn't intended to reproduce my entire computer. It is intended to reproduce the environment I work in.

## Why Fedora?

I don't have a particularly elaborate answer for this. Fedora works well for what I do, I enjoy using it, and I would rather spend my time working on my projects than continuously switching Linux distributions.

Could I make this environment more minimal? Probably.

Could I automate more of it? Absolutely.

Am I going to? Probably not.

