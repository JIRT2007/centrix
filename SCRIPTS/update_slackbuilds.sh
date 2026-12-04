#!/bin/bash

# EJECUCION DE SCRIPT COMO ROOT:
if [ "$(id -u)" -ne 0 ]; then
	exec su -c "exec bash $(printf '%q' "$0") $(printf '%q ' "$@")"
fi

update_papirus(){}
update_jetbrains(){}
update_fpc(){}
update_dtc(){}
update_qemu(){}
update_vscodium(){}
update_obsidian(){}
update_libminizip(){}
update_botan(){}
update_keepassxc(){}
update_btop(){}

# OBTENER VERSION LOCAL:

PAPIRUS_LOCAL=$(cat $HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.info | grep '^VERSION=' | cut -d '"' -f 2)
JETBRAINS_LOCAL=$(cat $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.info | grep '^VERSION=' | cut -d '"' -f 2)
FPC_LOCAL=$(cat $HOME/slackbuilds/fpc/fpc/fpc.info | grep '^VERSION=' | cut -d '"' -f 2)
LIBSLIRP_LOCAL=$(cat $HOME/slackbuilds/libslirp/libslirp/libslirtp.info | grep '^VERSION=' | cut -d '"' -f 2) 
DTC_LOCAL=$(cat $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.info | grep '^VERSION=' | cut -d '"' -f 2)
QEMU_LOCAL=$(cat $HOME/slackbuilds/qemu/qemu/qemu.info | grep '^VERSION=' | cut -d '"' -f 2)
VSCODIUM_LOCAL=$(cat $HOME/slackbuilds/vscodium/vscodium/vscodium.info | grep '^VERSION=' | cut -d '"' -f 2)
OBSIDIAN_LOCAL=$(cat $HOME/slackbuilds/obsidian/obsidian/obsidian.info | grep '^VERSION=' | cut -d '"' -f 2)
LIBMINIZIP_LOCAL=$(cat $HOME/slackbuilds/libminizip/libminizip/libminizip.info | grep '^VERSION=' | cut -d '"' -f 2)
BOTAN_LOCAL=$(cat $HOME/slackbuilds/botan/Botan/Botan.info | grep '^VERSION=' | cut -d '"' -f 2)
KEEPASSXC_LOCAL=$(cat $HOME/slackbuilds/keepassxc/keepassxc/keepassxc.info | grep '^VERSION=' | cut -d '"' -f 2)
BTOP_LOCAL=$(cat $HOME/slackbuilds/btop/btop/btop.info | grep '^VERSION=' | cut -d '"' -f 2)

# OBTENER VERSION GLOBAL:

PAPIRUS_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/desktop/papirus-icon-theme/papirus-icon-theme.info | grep '^VERSION=' | cut -d '"' -f 2)
JETBRAINS_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/system/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.info | grep '^VERSION=' | cut -d '"' -f 2)
FPC_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/development/fpc/fpc.info | grep '^VERSION=' | cut -d '"' -f 2)
LIBSLIRTP_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/libraries/libslirp/libslirp.info | grep '^VERSION=' | cut -d '"' -f 2)
DRC_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/development/device-tree-compiler/device-tree-compiler.info | grep '^VERSION=' | cut -d '"' -f 2)
QEMU_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/system/qemu/qemu.info | grep '^VERSION=' | cut -d '"' -f 2)
VSCODIUM_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/development/vscodium/vscodium.info | grep '^VERSION=' | cut -d '"' -f 2)
OBSIDIAN_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/development/obsidian/obsidian.info | grep '^VERSION=' | cut -d '"' -f 2)
LIBMINIZIP_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/libraries/libminizip/libminizip.info | grep '^VERSION=' | cut -d '"' -f 2)
BOTAN_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/libraries/Botan/Botan.info | grep '^VERSION=' | cut -d '"' -f 2)
KEEPASSXC_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/office/keepassxc/keepassxc.info | grep '^VERSION=' | cut -d '"' -f 2)
BTOP_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/system/btop/btop.info | grep '^VERSION=')

# COMPARAR VERSIONES:

if [[ "$PAPIRUS_LOCAL" != "$PAPIRUS_GLOBAL" ]]; then update_papirus
if [[ "$JETBRAINS_LOCAL" != "$JETBRAINS_GLOBAL" ]]; then update_jetbrains
if [[ "$FPC_LOCAL" != "$FPC_GLOBAL" ]]; then update_fpc
if [[ "$DTC_LOCAL" != "$DTC_GLOBAL" ]]; then update_dtc
if [[ "$QEMU_LOCAL" != "$QEMU_GLOBAL" ]]; then update_qemu
if [[ "$VSCODIUM_LOCAL" != "$VSCODIUM_GLOBAL" ]]; then update_vscodium
if [[ "$OBSIDIAN_LOCAL" != "$OBSIDIAN_GLOBAL" ]]; then update_obsidian
if [[ "$LIBMINIZIP_LOCAL" != "$LIBMINIZIP_GLOBAL" ]]; then update_libminizip
if [[ "$BOTAN_LOCAL" != "$BOTAN_GLOBAL" ]]; then update_botan
if [[ "$KEEPASSXC_LOCAL" != "$KEEPASSXC_GLOBAL" ]]; then update_keepassxc
if [[ "$BTOP_LOCAL" != "$BTOP_GLOBAL" ]]; then update_btop
