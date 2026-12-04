#!/bin/bash

# EJECUCION DE SCRIPT COMO ROOT:
if [ "$(id -u)" -ne 0 ]; then
	exec su -c "exec bash $(printf '%q' "$0") $(printf '%q ' "$@")"
fi

# BTOP
btop(){
echo ""
read -p "You want to install Btop? [y/n] " optionBTOP
case $optionBTOP in
	[yY])
	mkdir -p $HOME/slackbuilds/btop

	wget -P $HOME/slackbuilds/btop/ https://slackbuilds.org/slackbuilds/15.0/system/btop.tar.gz
	tar -xvf $HOME/slackbuilds/btop/btop.tar.gz -C $HOME/slackbuilds/btop/
	
	FUENTE_BTOP=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/btop/btop/btop.info" | tail -n 1 | sed 's/"$//')
	wget -P $HOME/slackbuilds/btop/btop/ $FUENTE_BTOP
	
	chmod +x $HOME/slackbuilds/btop/btop/btop.SlackBuild
	bash $HOME/slackbuilds/btop/btop/btop.SlackBuild
	installpkg /tmp/btop-*
	;;

	[nN])
	;;

	*)
	echo "Order not found."
	sleep 1
	;;
esac
}

# KEEPASSXC
keepassxc(){
echo ""
read -p "You want to install KeePassXC? [y/n] " optionKEEPASSXC
case $optionKEEPASSXC in
	[yY])
	mkdir -p $HOME/slackbuilds/libminizip
	mkdir -p $HOME/slackbuilds/botan
	mkdir -p $HOME/slackbuilds/keepassxc
	
	wget -P $HOME/slackbuilds/libminizip/ https://slackbuilds.org/slackbuilds/15.0/libraries/libminizip.tar.gz
	wget -P $HOME/slackbuilds/botan/ https://slackbuilds.org/slackbuilds/15.0/libraries/Botan.tar.gz
	wget -P $HOME/slackbuilds/keepassxc/ https://slackbuilds.org/slackbuilds/15.0/office/keepassxc.tar.gz
	tar -xvf $HOME/slackbuilds/libminizip/libminizip.tar.gz -C $HOME/slackbuilds/libminizip/
	tar -xvf $HOME/slackbuilds/botan/Botan.tar.gz -C $HOME/slackbuilds/botan/
	tar -xvf $HOME/slackbuilds/keepassxc/keepassxc.tar.gz -C $HOME/slackbuilds/keepassxc/

	FUENTE_LIBMINIZIP=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/libminizip/libminizip/libminizip.info" | sed 's/"$//')
	FUENTE_BOTAN=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/botan/Botan/Botan.info" | tail -n 1 | sed 's/"$//')
	FUENTE_KEEPASSXC=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/keepassxc/keepassxc/keepassxc.info" | tail -n 1 | sed 's/"$//')
	wget -P $HOME/slackbuilds/libminizip/libminizip/ $FUENTE_LIBMINIZIP
	wget -P $HOME/slackbuilds/botan/Botan/ $FUENTE_BOTAN
	wget -P $HOME/slackbuilds/keepassxc/keepassxc/ $FUENTE_KEEPASSXC

	chmod +x $HOME/slackbuilds/libminizip/libminizip/libminizip.SlackBuild
	chmod +x $HOME/slackbuilds/botan/Botan/Botan.SlackBuild
	bash $HOME/slackbuilds/libminizip/libminizip/libminizip.SlackBuild
	bash $HOME/slackbuilds/botan/Botan/Botan.SlackBuild
	installpkg /tmp/libminizip-*
	installpkg /tmp/Botan-*

	chmod +x $HOME/slackbuilds/keepassxc/keepassxc/keepassxc.SlackBuild
	bash $HOME/slackbuilds/keepassxc/keepassxc/keepassxc.SlackBuild
	installpkg /tmp/keepassxc-*
	;;

	[nN])
	;;

	*)
	echo "Order not found."
	sleep 1
	;;
esac
}


# OBSIDIAN
obsidian(){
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
}

# VSCODIUM
vscodium(){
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
}

# QEMU
kvmqemu(){
echo ""
read -p "You want to install KVM/Qemu? [y/n] " optionQEMU
case $optionQEMU in
	[yY])
	mkdir -p $HOME/slackbuilds/device-tree-compiler
	mkdir -p $HOME/slackbuilds/libslirp
	mkdir -p $HOME/slackbuilds/qemu

	wget -P $HOME/slackbuilds/device-tree-compiler/ https://slackbuilds.org/slackbuilds/15.0/development/device-tree-compiler.tar.gz
	wget -P $HOME/slackbuilds/libslirp/ https://slackbuilds.org/slackbuilds/15.0/libraries/libslirp.tar.gz
	wget -P $HOME/slackbuilds/qemu/ https://slackbuilds.org/slackbuilds/15.0/system/qemu.tar.gz
	tar -xvf $HOME/slackbuilds/device-tree-compiler/device-tree-compiler.tar.gz -C $HOME/slackbuilds/device-tree-compiler/
	tar -xvf $HOME/slackbuilds/libslirp/libslirp.tar.gz -C $HOME/slackbuilds/libslirp/
	tar -xvf $HOME/slackbuilds/qemu/qemu.tar.gz -C $HOME/slackbuilds/qemu/

	FUENTE_DTC=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.info" | tail -n 1 | sed 's/"$//')
	FUENTE_LIBSLIRP=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/libslirp/libslirp/libslirp.info" | tail -n 1 | sed 's/"$//')
	FUENTE_QEMU=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/qemu/qemu/qemu.info" | tail -n 1 | sed 's/"$//')
	wget -P $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/ $FUENTE_DTC
	wget -P $HOME/slackbuilds/libslirp/libslirp/ $FUENTE_LIBSLIRP
	wget -P $HOME/slackbuilds/qemu/qemu/ $FUENTE_QEMU

	chmod +x $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.SlackBuild
	chmod +x $HOME/slackbuilds/libslirp/libslirp/libslirp.SlackBuild
	chmod +x $HOME/slackbuilds/qemu/qemu/qemu.SlackBuild
	bash $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.SlackBuild
	installpkg /tmp/device-tree-compiler-*
	bash $HOME/slackbuilds/libslirp/libslirp/libslirp.SlackBuild
	installpkg /tmp/libslirp-*
	SLIRP=yes bash $HOME/slackbuilds/qemu/qemu/qemu.SlackBuild
	installpkg /tmp/qemu-*
	;;

	[nN])
	;;

	*)
	echo "Order not found."
	sleep 1
	;;
esac
}

# FPC
freepascal(){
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
}

while true; do 
	clear

cat << "EOF"
*----------------------------------*
| Centrix Slackbuilds manager      |
*----------------------------------*
| [1] FreePASCAL Compiler (x86_64) |
| [2] KVM/QEMU Full                |
| [3] VSCodium                     |
| [4] Obsidian                     |
| [5] KeePassXC                    |
| [6] Btop                         |
*----------------------------------*
| [q] EXIT                         |
*----------------------------------*  
EOF
	read -p "Enter your option: " optionMAIN
	case $optionMAIN in
		1) freepascal ;;
		2) kvmqemu ;;
		3) vscodium ;;
		4) obsidian ;;
		5) keepassxc ;;
		6) btop ;;

		q)
		clear
		exit 0
		;;

		*)
		echo "Order not found."
		sleep 1
		;;
	esac

done
