#!/bin/bash

# ACTUALIZAR SISTEMA:
sudo apt update -y && sudo apt upgrade -y

# ELIMINAR PROGRAMAS:
sudo apt purge -y \
	debian-reference-* \
	xfce4-taskmanager \
	libreoffice-* \
	xfce4-notes \
	ristretto \
	quodlibet \
	xarchiver \
	synaptic \
	mousepad \
	exfalso \
	xfburn \
	xterm \
	xsane \
	lynx \
	nano 
	
sudo apt autoremove -y 

# INSTALAR PROGRAMAS:

sudo apt install -y \
	xfce4-power-manager-plugins \
	xfce4-systemload-plugin \
	fonts-jetbrains-mono \
	xfce4-power-manager \
	papirus-icon-theme \
	gnome-themes-extra \
	adwaita-icon-theme \
	firefox-esr \
	fastfetch \
	keepassxc \
	alacritty \
	tmux \
	vim

mkdir -p $HOME/.config/fastfetch
cp $HOME/centrix/DESIGN/config.jsonc $HOME/.config/fastfetch/config.jsonc

mkdir -p $HOME/.config/procps
cp $HOME/centrix/DESIGN/toprc $HOME/.config/procps/toprc
