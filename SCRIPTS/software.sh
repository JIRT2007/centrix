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
	xfce4-whiskermenu-plugin \
	fonts-jetbrains-mono \
	papirus-icon-theme \
	gnome-themes-extra \
	adwaita-icon-theme \
	firefox-esr \
	fastfetch \
	keepassxc \
	alacritty \
	tmux \
	btop \
	vim
