#!/bin/bash

# EJECUCION DE SCRIPT COMO ROOT:
if [ "$(id -u)" -ne 0 ]; then
	exec su -c "exec bash $(printf '%q' "$0") $(printf '%q ' "$@")"
fi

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

