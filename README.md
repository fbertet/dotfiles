# Dotfiles

[![GitHub License](https://img.shields.io/github/license/fbertet/dotfiles?label=License)](LICENSE)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-%23FE5196?logo=conventionalcommits&logoColor=white)](https://conventionalcommits.org)

<p align="center">
  <img src="logo.png" alt="Dotfiles logo" width="150">
</p>

<p align="center">
  <em>Dotfiles I use for Software development (Vim, Zsh, Git, ...)</em>
</p>

<p align="center">
  <a href="#overview">Overview</a> •
  <a href="#how-to">How to</a> •
  <a href="#license">License</a>
</p>

---

## Overview

This repository contains my personal dotfiles for vim, zsh, git, etc. that I
use on macOS and Linux servers.


## How to

Made to be deployed with [mac-configuration](https://github.com/fbertet/mac-configuration) Ansible Playbook using [geerlingguy.dotfiles](https://galaxy.ansible.com/ui/standalone/roles/geerlingguy/dotfiles/documentation/) Ansible role.

Alternative approach to deploy them manually:
``` sh
# Clone this repository.
git clone git@github.com:fbertet/dotfiles.git

# Create symbolic links for each dotfile.
ln -s $(pwd)/.vimrc ~/.vimrc
ln -s $(pwd)/.zshrc ~/.zshrc
[...]
```


## License

This project is licensed under the MIT License – see the [LICENSE](LICENSE) file for details.
