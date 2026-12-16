## Installing instructions
### Core installation
**Warning** Both Stow steps permanently replace conflicting files, links and
directories in your home without backups. Unrelated files in shared directories
are kept.

Username should be `salvador`. Of course, git should be installed and
configured. Also, `stow` must be installed.

**Remember to clone with `--recurse-submodules`** to include the i3blocks
scripts.

```shell
git clone --recurse-submodules git@github.com:SalvadorBrandolin/dotfiles.git ~/dotfiles
```

```shell
cd ~/dotfiles
./setup/1_initial_confs.sh
```

After rebooting:

```shell
cd ~/dotfiles
./setup/2_sudo_setup.sh
```

After rebooting:

```shell
cd ~/dotfiles
./setup/3_no_sudo_setup.sh
```

Finally:

```shell
cd ~/dotfiles
./setup/stow.sh
./setup/4_git_cloning.sh
chsh -s $(which zsh)
```

### By hand installation
- vscode
- OpenChrom
- Rclone
  - rclone bisync $REMOTE_PAPERS $LOCAL_PAPERS -P --resync --resync-mode path2
- Zotero plugins
  - Zotero better bibtex
  - Zotero better notes
  - ZotMoov (https://github.com/wileyyugioh/zotmoov)
- Clone personal repositories


### Actual wallpaper
![wallpaper](wallpapers/dmc.jpg)
