#!/bin/bash
# <xbar.title>dotfiles</xbar.title>
# <xbar.desc>Is this machine in sync with the dotfiles repo? Details: dots help</xbar.desc>
# <swiftbar.hideAbout>true</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# feature "menubar" in the chezmoi repo. all logic lives in ~/.local/bin/dots.
exec "$HOME/.local/bin/dots" swiftbar
