# dotfiles

My machines' config, managed with [chezmoi](https://www.chezmoi.io). Each machine picks a **role**, a role is a list of **features**, and each feature owns some files, casks and shell snippets.

## Roles

| role | features |
|---|---|
| workhorse | ghostty, ai-accounts |
| light | ghostty |
| terminal | ghostty |

The lists live in [`home/.chezmoidata/roles.yaml`](home/.chezmoidata/roles.yaml). Change them there and every machine picks it up on its next `chezmoi update`.

## Set up a machine

```sh
brew install chezmoi
chezmoi init --apply pvinis
```

It asks for the role once, plus optional extra features to add or drop. The answers stay on that machine in `~/.config/chezmoi/chezmoi.toml`.

To change one machine later, edit `add` / `drop` there (space separated), then run `chezmoi apply`. To pick a new role, run `chezmoi init --prompt`.

## Features

[`home/.chezmoidata/catalog.yaml`](home/.chezmoidata/catalog.yaml) says what each feature owns, mackup-style:

```yaml
ghostty:
  casks: [ghostty, font-monaspace]
  xdg_config_paths: [ghostty/config]          # relative to ~/.config
  home_paths: ["Library/Application Support/com.mitchellh.ghostty"]  # relative to ~
```

Files of features a machine doesn't have are skipped (`home/.chezmoiignore`). Casks and brews get installed when a feature is on, and are never uninstalled.

### Add an app

1. Look up its paths in mackup's list: `https://github.com/lra/mackup/blob/master/src/mackup/applications/<app>.cfg`
   (`[configuration_files]` → `home_paths`, `[xdg_configuration_files]` → `xdg_config_paths`).
2. Add an entry to `catalog.yaml`.
3. `chezmoi add` the files that exist on this machine.
4. Add the feature to a role in `roles.yaml`, or to one machine's `add`.

## Shell

`~/.zshrc` stays your own file. chezmoi only appends one line that loads `~/.config/zsh/conf.d/*.zsh`, and each feature drops its snippet there (`home/dot_config/zsh/conf.d/`).

Snippets that prompt (pickers, `read -k`) must skip themselves when `CLAUDECODE` or `OPENBOT_AGENT_PROCESS` is set, so agent shells don't hang.

## Day to day

```sh
chezmoi edit ~/.config/ghostty/config      # or edit the file, then: chezmoi re-add
chezmoi git -- commit -am "ghostty: bigger font" && chezmoi git push
chezmoi update                              # on the other machines
```

Sync goes through git only, not Syncthing or iCloud.

## Old setup

The previous fish / hammerspoon / mackup-era tree is kept at tag [`fish-era`](https://github.com/pvinis/dotfiles/tree/fish-era).
