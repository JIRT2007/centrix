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
	tmux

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

#########################
### SOFTWARE OPCIONAL ###
#########################

	###########
	### FPC ###
	###########
	echo ""
	read -p "You want to install FreePascal Compiler (64bits)? [y/n] " optionFPC
 	case $optionFPC in
		[yY])
		mkdir -p $HOME/slackbuilds/fpc

		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/fpc/ https://slackbuilds.org/slackbuilds/15.0/development/fpc.tar.gz
		tar -xvf $HOME/slackbuilds/fpc/fpc.tar.gz -C $HOME/slackbuilds/fpc/

		# DESCARGAR CODIGO FUENTE:
		FUENTE_FPC=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/fpc/fpc/fpc.info" | grep x86_64)
		FPCBUILD=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/fpc/fpc/fpc.info" | grep fpcbuild | head -n 1)
		wget -P $HOME/slackbuilds/fpc/fpc/ $FUENTE_FPC
		wget -P $HOME/slackbuilds/fpc/fpc/ $FPCBUILD

		chmod +x $HOME/slackbuilds/fpc/fpc/fpc.SlackBuild
		SRC=no bash $HOME/slackbuilds/fpc/fpc/fpc.SlackBuild
		installpkg /tmp/fpc-*
		;;

		[nN])
		;;

		*)
		echo "Order not found."
		sleep 1
		;;
	esac

	############
	### QEMU ###
	############
	echo ""
	read -p "You want to install KVM/Qemu? [y/n] " optionQEMU
    	case $optionQEMU in
		[yY])
		mkdir -p $HOME/slackbuilds/device-tree-compiler
		mkdir -p $HOME/slackbuilds/qemu

		wget -P $HOME/slackbuilds/device-tree-compiler/ https://slackbuilds.org/slackbuilds/15.0/development/device-tree-compiler.tar.gz
		wget -P $HOME/slackbuilds/qemu/ https://slackbuilds.org/slackbuilds/15.0/system/qemu.tar.gz
		tar -xvf $HOME/slackbuilds/device-tree-compiler/device-tree-compiler.tar.gz -C $HOME/slackbuilds/device-tree-compiler/
		tar -xvf $HOME/slackbuilds/qemu/qemu.tar.gz -C $HOME/slackbuilds/qemu/

		FUENTE_DTC=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.info" | tail -n 1 | sed 's/"$//')
		FUENTE_QEMU=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/qemu/qemu/qemu.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/ $FUENTE_DTC
		wget -P $HOME/slackbuilds/qemu/qemu/ $FUENTE_QEMU

		chmod +x $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.SlackBuild
		chmod +x $HOME/slackbuilds/qemu/qemu/qemu.SlackBuild
		bash $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.SlackBuild
		installpkg /tmp/device-tree-compiler-*
		bash $HOME/slackbuilds/qemu/qemu/qemu.SlackBuild
		installpkg /tmp/qemu-*
		;;

		[nN])
		;;

		*)
		echo "Order not found."
		sleep 1
		;;
	esac

	################
	### VSCODIUM ###
	################
	echo ""
	read -p "You want to install VSCodium? [y/n] " optionVSCODIUM
	case $optionVSCODIUM in
		[yY])
		mkdir -p $HOME/slackbuilds/vscodium

		wget -P $HOME/slackbuilds/vscodium/ https://slackbuilds.org/slackbuilds/15.0/development/vscodium.tar.gz
		tar -xvf $HOME/slackbuilds/vscodium/vscodium.tar.gz -C $HOME/slackbuilds/vscodium/

		FUENTE_VSCODIUM=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/vscodium/vscodium/vscodium.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/vscodium/vscodium/ $FUENTE_VSCODIUM

		chmod +x $HOME/slackbuilds/vscodium/vscodium/vscodium.SlackBuild
		bash $HOME/slackbuilds/vscodium/vscodium/vscodium.SlackBuild
		installpkg /tmp/vscodium-*
		;;

		[nN])
		;;

		*)
		echo "Order not found."
		sleep 1
		;;
    	esac

	################
	### OBSIDIAN ###
	################
	echo ""
	read -p "You want to install Obsidian? [y/n] " optionOBSIDIAN
	case $optionOBSIDIAN in
		[yY])
		mkdir -p $HOME/slackbuilds/obsidian

		wget -P $HOME/slackbuilds/obsidian/ https://slackbuilds.org/slackbuilds/15.0/development/obsidian.tar.gz
		tar -xvf $HOME/slackbuilds/obsidian/obsidian.tar.gz -C $HOME/slackbuilds/obsidian/

		FUENTE_OBSIDIAN=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/obsidian/obsidian/obsidian.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/obsidian/obsidian/ $FUENTE_OBSIDIAN

		chmod +x $HOME/slackbuilds/obsidian/obsidian/obsidian.SlackBuild
		bash $HOME/slackbuilds/obsidian/obsidian/obsidian.SlackBuild
		installpkg /tmp/obsidian-*
		;;

		[nN])
		;;

		*)
		echo "Order not found."
		sleep 1
		;;
	esac
