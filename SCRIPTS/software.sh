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
	nano \
	htop 
# INSTALAR PROGRAMAS:
slackpkg install \
	firefox \
	blueman \
	tmux \
	xdm

slackpkg upgrade mozilla-nss

###################
### DIRECTORIOS ###
###################

# GENERAR DIRECTORIOS PROGRAMAS:
mkdir -p $HOME/slackbuilds/papirus
mkdir -p $HOME/slackbuilds/keepassxc
mkdir -p $HOME/slackbuilds/jetbrains
mkdir -p $HOME/slackbuilds/btop
# GENERAR DIRECTORIOS DEPENDENCIAS:
mkdir -p $HOME/slackbuilds/libminizip
mkdir -p $HOME/slackbuilds/botan

####################
### DEPENDENCIAS ###
####################

# DESCARGAR SLACKBUILD:
wget -P $HOME/slackbuilds/libminizip/ https://slackbuilds.org/slackbuilds/15.0/libraries/libminizip.tar.gz
wget -P $HOME/slackbuilds/botan/ https://slackbuilds.org/slackbuilds/15.0/libraries/Botan.tar.gz
tar -xvf $HOME/slackbuilds/libminizip/libminizip.tar.gz -C $HOME/slackbuilds/libminizip/
tar -xvf $HOME/slackbuilds/botan/Botan.tar.gz -C $HOME/slackbuilds/botan/

# DESCARGAR CODIGO FUENTE:
FUENTE_LIBMINIZIP=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/libminizip/libminizip/libminizip.info" | sed 's/"$//')
FUENTE_BOTAN=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/botan/Botan/Botan.info" | tail -n 1 | sed 's/"$//')
wget -P $HOME/slackbuilds/libminizip/libminizip/ $FUENTE_LIBMINIZIP
wget -P $HOME/slackbuilds/botan/Botan/ $FUENTE_BOTAN

# COMPILAR SLACKBUILD:
chmod +x $HOME/slackbuilds/libminizip/libminizip/libminizip.SlackBuild
chmod +x $HOME/slackbuilds/botan/Botan/Botan.SlackBuild
bash $HOME/slackbuilds/libminizip/libminizip/libminizip.SlackBuild
bash $HOME/slackbuilds/botan/Botan/Botan.SlackBuild

# INSTALAR SLACKBUILD:
installpkg /tmp/libminizip-*
installpkg /tmp/Botan-*

############################
### PROGRAMAS SLACKBUILD ###
############################

# DESCARGAR SLACKBUILD:
wget -P $HOME/slackbuilds/papirus https://slackbuilds.org/slackbuilds/15.0/desktop/papirus-icon-theme.tar.gz
wget -P $HOME/slackbuilds/keepassxc/ https://slackbuilds.org/slackbuilds/15.0/office/keepassxc.tar.gz
wget -P $HOME/slackbuilds/jetbrains/ https://slackbuilds.org/slackbuilds/15.0/system/ttf-nerd-fonts-jetbrains-mono.tar.gz
wget -P $HOME/slackbuilds/btop/ https://slackbuilds.org/slackbuilds/15.0/system/btop.tar.gz
tar -xvf $HOME/slackbuilds/papirus/papirus-icon-theme.tar.gz -C $HOME/slackbuilds/papirus/
tar -xvf $HOME/slackbuilds/keepassxc/keepassxc.tar.gz -C $HOME/slackbuilds/keepassxc/
tar -xvf $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono.tar.gz -C $HOME/slackbuilds/jetbrains/
tar -xvf $HOME/slackbuilds/btop/btop.tar.gz -C $HOME/slackbuilds/btop/

# DESCARGAR CODIGO FUENTE:
FUENTE_PAPIRUS=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.info" | tail -n 1 | sed 's/"$//')
FUENTE_KEEPASSXC=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/keepassxc/keepassxc/keepassxc.info" | tail -n 1 | sed 's/"$//')
FUENTE_JETBRAINS=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.info" | tail -n 1 | sed 's/"$//')
FUENTE_BTOP=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/btop/btop/btop.info" | tail -n 1 | sed 's/"$//')
wget -P $HOME/slackbuilds/papirus/papirus-icon-theme $FUENTE_PAPIRUS
wget -P $HOME/slackbuilds/keepassxc/keepassxc/ $FUENTE_KEEPASSXC
wget -P $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ $FUENTE_JETBRAINS
wget -P $HOME/slackbuilds/btop/btop/ $FUENTE_BTOP

# COMPILAR SLACKBUILD
chmod +x $HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.SlackBuild
chmod +x $HOME/slackbuilds/keepassxc/keepassxc/keepassxc.SlackBuild
chmod +x $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.SlackBuild
chmod +x $HOME/slackbuilds/btop/btop/btop.SlackBuild
bash $HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.SlackBuild
bash $HOME/slackbuilds/keepassxc/keepassxc/keepassxc.SlackBuild
bash $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.SlackBuild
bash $HOME/slackbuilds/btop/btop/btop.SlackBuild

# INSTALAR SLACKBUILD:
installpkg /tmp/papirus-icon-theme-*
installpkg /tmp/keepassxc-*
installpkg /tmp/ttf-nerd-fonts-jetbrains-mono-*
installpkg /tmp/btop-*
