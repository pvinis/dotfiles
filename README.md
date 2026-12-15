# dotfiles

My machines' config, managed with [chezmoi](https://www.chezmoi.io). Each machine picks a **role**, a role is a list of **features**, and each feature owns some files, casks and shell snippets.

## Roles

| role | features |
|---|---|
| workhorse | ghostty, dots, menubar, ai-accounts |
| light | ghostty, dots, menubar |
| terminal | ghostty, dots |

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

`dots` (feature `dots`, in `~/.local/bin`) tells you where this machine stands:

```text
$ dots
dotfiles · blue6 · workhorse (ghostty dots menubar ai-accounts)
↓ 1 new in the repo (dots update)
    ghostty: bigger font · purple · 2 hours ago
✎ 1 edited here, apply would overwrite (dots save, or dots diff)
    ~/.config/zsh/conf.d/40-ai-accounts.zsh
```

| state | meaning | fix |
|---|---|---|
| ↓ new in the repo | another machine pushed | `dots preview`, `dots update` |
| ● to apply | repo is ahead of this machine's files | `dots diff`, `dots apply` |
| ✎ edited here | a managed file was changed in place | `dots save` (into the repo) or `dots apply` (throw away) |
| ↑ not uploaded | repo has uncommitted or unpushed changes | `dots commit`, `dots push` |

`dots commit` adds a `Machine:` trailer, so the other machines see where a change came from. `dots json` prints the same as JSON.

The `menubar` feature puts this in the menu bar with [SwiftBar](https://github.com/swiftbar/SwiftBar): `~/.config/swiftbar/dotfiles.5m.sh` runs `dots swiftbar` every 5 minutes, and after every `chezmoi apply` / `update` / `re-add`. It checks GitHub at most every 10 minutes. The cask is skipped when any `/Applications/SwiftBar*.app` is already there. The plugin folder is set to `~/.config/swiftbar` only if SwiftBar has none yet.

Plain chezmoi works too:

```sh
chezmoi edit ~/.config/ghostty/config      # or edit the file, then: chezmoi re-add
chezmoi git -- commit -am "ghostty: bigger font" && chezmoi git push
chezmoi update                              # on the other machines
```

Sync goes through git only, not Syncthing or iCloud.

## Old setup

The previous fish / hammerspoon / mackup-era tree is kept at tag [`fish-era`](https://github.com/pvinis/dotfiles/tree/fish-era).
