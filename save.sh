#!/usr/bin/env bash
#
#
# Save current package names to the package list files
#
#

source "$HOME/Dotfiles/utils.sh"
CFG="$(dir_repo)/config/packages"
mkdir -p "$CFG"
cd "$CFG"

if [ "$(command -v brew)" ]; then
	info "Saving installed Homebrew package names to '$CFG/homebrew.list.txt'"
	brew leaves > "$CFG/homebrew.list.txt"
fi

if [ "$(command -v flatpak)" ]; then
	info "Saving installed Flatpak package names to '$CFG/flatpak.list.txt'"
	flatpak list --app --columns=application | tail -n +1 > "$CFG/flatpak.list.txt"
fi

if [ "$(command -v pacman)" ]; then
	info "Saving installed Pacman package names to '$CFG/pacman.list.txt'"
	pacman -Qqm > "$CFG/pacman.list.txt"
fi

if [ "$(command -v rpm-ostree)" ]; then
	info "Saving installed rpm-ostree package names to '$CFG/rpm-ostree.list.txt'"
	rpm-ostree status --json | jq -r '.deployments[] | select(.booted == true) | .packages[]' > "$CFG/rpm-ostree.list.txt"
fi

if [ "$(command -v gnome-extensions)" ]; then
	info "Saving installed Gnome Extension names to '$CFG/gnome-extension.list.txt'"
	gnome-extensions list --user > "$CFG/gnome-extension.list.txt"
fi

