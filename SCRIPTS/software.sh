#!/bin/bash

# EJECUCION DE SCRIPT COMO ROOT:
if [ "$(id -u)" -ne 0 ]; then
	exec su -c "exec bash $(printf '%q' "$0") $(printf '%q ' "$@")"
fi

########################################
### PROGRAMAS REPOSITORIOS SLACKWARE ###
########################################

# ACTUALIZAR SISTEMA:
slackpkg update && slackpkg upgrade-all
# ELIMINAR PROGRAMAS:
slackpkg remove \
	links \
	lynx \
	nano 

# INSTALAR PROGRAMAS:
slackpkg install \
	firefox \
	blueman \
	tmux \
	xdm

slackpkg upgrade mozilla-nss

############################
### PROGRAMAS SLACKBUILD ###
############################

# DIRECTORIOS 
mkdir -p $HOME/slackbuilds/papirus
mkdir -p $HOME/slackbuilds/jetbrains

# DESCARGAR SLACKBUILD:
wget -P $HOME/slackbuilds/papirus https://slackbuilds.org/slackbuilds/15.0/desktop/papirus-icon-theme.tar.gz
wget -P $HOME/slackbuilds/jetbrains/ https://slackbuilds.org/slackbuilds/15.0/system/ttf-nerd-fonts-jetbrains-mono.tar.gz
tar -xvf $HOME/slackbuilds/papirus/papirus-icon-theme.tar.gz -C $HOME/slackbuilds/papirus/
tar -xvf $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono.tar.gz -C $HOME/slackbuilds/jetbrains/

# DESCARGAR CODIGO FUENTE:
FUENTE_PAPIRUS=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.info" | tail -n 1 | sed 's/"$//')
FUENTE_JETBRAINS=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.info" | tail -n 1 | sed 's/"$//')
wget -P $HOME/slackbuilds/papirus/papirus-icon-theme $FUENTE_PAPIRUS
wget -P $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ $FUENTE_JETBRAINS

# COMPILAR SLACKBUILD E INSTALAR:
chmod +x $HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.SlackBuild
chmod +x $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.SlackBuild
bash $HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.SlackBuild
bash $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.SlackBuild
installpkg /tmp/papirus-icon-theme-*
installpkg /tmp/ttf-nerd-fonts-jetbrains-mono-*