#!/bin/bash

# EJECUCION DE SCRIPT COMO ROOT:
if [ "$(id -u)" -ne 0 ]; then
	exec su -c "exec bash $(printf '%q' "$0") $(printf '%q ' "$@")"
fi

# PAPIRUS ICON THEME:
if [[ -f "$HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.info" ]]; then
	
	PAPIRUS_LOCAL=$(cat $HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.info | grep '^VERSION=' | cut -d '"' -f 2)
	PAPIRUS_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/desktop/papirus-icon-theme/papirus-icon-theme.info | grep '^VERSION=' | cut -d '"' -f 2)
	
	if [[ "$PAPIRUS_LOCAL" != "$PAPIRUS_GLOBAL" ]]; then 
		rm -r $HOME/slackbuilds/papirus
		mkdir -p $HOME/slackbuilds/papirus

		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/papirus https://slackbuilds.org/slackbuilds/15.0/desktop/papirus-icon-theme.tar.gz
		tar -xvf $HOME/slackbuilds/papirus/papirus-icon-theme.tar.gz -C $HOME/slackbuilds/papirus/
	
		# DESCARGAR CODIGO FUENTE:
		FUENTE_PAPIRUS=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/papirus/papirus-icon-theme $FUENTE_PAPIRUS
	
		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.SlackBuild
		bash $HOME/slackbuilds/papirus/papirus-icon-theme/papirus-icon-theme.SlackBuild
		upgradepkg /tmp/papirus-icon-theme-*
	fi 
fi

# JETBRAINS FONT:
if [[ -f "$HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.info" ]]; then
	
	JETBRAINS_LOCAL=$(cat $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.info | grep '^VERSION=' | cut -d '"' -f 2)
	JETBRAINS_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/system/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.info | grep '^VERSION=' | cut -d '"' -f 2)
	
	if [[ "$JETBRAINS_LOCAL" != "$JETBRAINS_GLOBAL" ]]; then
		rm -r $HOME/slackbuilds/jetbrains
		mkdir -p $HOME/slackbuilds/jetbrains

		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/jetbrains/ https://slackbuilds.org/slackbuilds/15.0/system/ttf-nerd-fonts-jetbrains-mono.tar.gz
		tar -xvf $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono.tar.gz -C $HOME/slackbuilds/jetbrains/

		# DESCARGAR CODIGO FUENTE:
		FUENTE_JETBRAINS=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ $FUENTE_JETBRAINS

		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.SlackBuild
		bash $HOME/slackbuilds/jetbrains/ttf-nerd-fonts-jetbrains-mono/ttf-nerd-fonts-jetbrains-mono.SlackBuild
		upgradepkg /tmp/ttf-nerd-fonts-jetbrains-mono-*
	fi 
fi

# FREEPASCAL COMPILER:
if [[ -f "$HOME/slackbuilds/fpc/fpc/fpc.info" ]]; then
	
	FPC_LOCAL=$(cat $HOME/slackbuilds/fpc/fpc/fpc.info | grep '^VERSION=' | cut -d '"' -f 2)
	FPC_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/development/fpc/fpc.info | grep '^VERSION=' | cut -d '"' -f 2)
	
	if [[ "$FPC_LOCAL" != "$FPC_GLOBAL" ]]; then

		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/fpc/ https://slackbuilds.org/slackbuilds/15.0/development/fpc.tar.gz
		tar -xvf $HOME/slackbuilds/fpc/fpc.tar.gz -C $HOME/slackbuilds/fpc/
	
		# DESCARGAR CODIGO FUENTE:
		FUENTE_FPC=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/fpc/fpc/fpc.info" | grep x86_64)
		FPCBUILD=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/fpc/fpc/fpc.info" | grep fpcbuild | head -n 1)
		wget -P $HOME/slackbuilds/fpc/fpc/ $FUENTE_FPC
		wget -P $HOME/slackbuilds/fpc/fpc/ $FPCBUILD

		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/fpc/fpc/fpc.SlackBuild
		SRC=no bash $HOME/slackbuilds/fpc/fpc/fpc.SlackBuild
		upgradepkg /tmp/fpc-*
	fi
fi

# LIBSLIRP:
if [[ -f "$HOME/slackbuilds/libslirp/libslirp/libslirp.info" ]]; then
	
	LIBSLIRP_LOCAL=$(cat $HOME/slackbuilds/libslirp/libslirp/libslirp.info | grep '^VERSION=' | cut -d '"' -f 2) 
	LIBSLIRP_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/libraries/libslirp/libslirp.info | grep '^VERSION=' | cut -d '"' -f 2)	
	
	if [[ "$LIBSLIRP_LOCAL" != "$LIBSLIRP_GLOBAL" ]]; then
		rm -r $HOME/slackbuilds/libslirp
		mkdir -p $HOME/slackbuilds/libslirp

		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/libslirp/ https://slackbuilds.org/slackbuilds/15.0/libraries/libslirp.tar.gz
		tar -xvf $HOME/slackbuilds/libslirp/libslirp.tar.gz -C $HOME/slackbuilds/libslirp/

		# DESCARGAR CODIGO FUENTE:
		FUENTE_LIBSLIRP=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/libslirp/libslirp/libslirp.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/libslirp/libslirp/ $FUENTE_LIBSLIRP

		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/libslirp/libslirp/libslirp.SlackBuild
		bash $HOME/slackbuilds/libslirp/libslirp/libslirp.SlackBuild
		upgradepkg /tmp/libslirp-*
	fi
fi

# DEVICE TREE COMPILER:
if [[ -f "$HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.info" ]]; then
	
	DTC_LOCAL=$(cat $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.info | grep '^VERSION=' | cut -d '"' -f 2)
	DTC_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/development/device-tree-compiler/device-tree-compiler.info | grep '^VERSION=' | cut -d '"' -f 2)

	if [[ "$DTC_LOCAL" != "$DTC_GLOBAL" ]]; then
		rm -r $HOME/slackbuilds/device-tree-compiler
		mkdir -p $HOME/slackbuilds/device-tree-compiler
		
		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/device-tree-compiler/ https://slackbuilds.org/slackbuilds/15.0/development/device-tree-compiler.tar.gz
		tar -xvf $HOME/slackbuilds/device-tree-compiler/device-tree-compiler.tar.gz -C $HOME/slackbuilds/device-tree-compiler/

		# DESCARGAR CODIGO FUENTE:
		FUENTE_DTC=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/ $FUENTE_DTC

		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.SlackBuild
		bash $HOME/slackbuilds/device-tree-compiler/device-tree-compiler/device-tree-compiler.SlackBuild
		upgradepkg /tmp/device-tree-compiler-*
	fi
fi

# KVM/QEMU:
if [[ -f "$HOME/slackbuilds/qemu/qemu/qemu.info" ]]; then

	QEMU_LOCAL=$(cat $HOME/slackbuilds/qemu/qemu/qemu.info | grep '^VERSION=' | cut -d '"' -f 2)
	QEMU_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/system/qemu/qemu.info | grep '^VERSION=' | cut -d '"' -f 2)

	if [[ "$QEMU_LOCAL" != "$QEMU_GLOBAL" ]]; then
		rm -r $HOME/slackbuilds/qemu
		mkdir -p $HOME/slackbuilds/qemu

		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/qemu/ https://slackbuilds.org/slackbuilds/15.0/system/qemu.tar.gz
		tar -xvf $HOME/slackbuilds/qemu/qemu.tar.gz -C $HOME/slackbuilds/qemu/

		# DESCARGAR CODIGO FUENTE:
		FUENTE_QEMU=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/qemu/qemu/qemu.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/qemu/qemu/ $FUENTE_QEMU

		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/qemu/qemu/qemu.SlackBuild
		SLIRP=yes bash $HOME/slackbuilds/qemu/qemu/qemu.SlackBuild
		upgradepkg /tmp/qemu-*
	fi 
fi

# VSCODIUM:
if [[ -f "$HOME/slackbuilds/vscodium/vscodium/vscodium.info" ]]; then
	VSCODIUM_LOCAL=$(cat $HOME/slackbuilds/vscodium/vscodium/vscodium.info | grep '^VERSION=' | cut -d '"' -f 2)
	VSCODIUM_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/development/vscodium/vscodium.info | grep '^VERSION=' | cut -d '"' -f 2)

	if [[ "$VSCODIUM_LOCAL" != "$VSCODIUM_GLOBAL" ]]; then
		rm -r $HOME/slackbuilds/vscodium
		mkdir -p $HOME/slackbuilds/vscodium

		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/vscodium/ https://slackbuilds.org/slackbuilds/15.0/development/vscodium.tar.gz
		tar -xvf $HOME/slackbuilds/vscodium/vscodium.tar.gz -C $HOME/slackbuilds/vscodium/

		# DESCARGAR CODIGO FUENTE:
		FUENTE_VSCODIUM=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/vscodium/vscodium/vscodium.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/vscodium/vscodium/ $FUENTE_VSCODIUM

		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/vscodium/vscodium/vscodium.SlackBuild
		bash $HOME/slackbuilds/vscodium/vscodium/vscodium.SlackBuild
		upgradepkg /tmp/vscodium-*
	fi 
fi 

# OBSIDIAN:
if [[ -f "$HOME/slackbuilds/obsidian/obsidian/obsidian.info" ]]; then
	
	OBSIDIAN_LOCAL=$(cat $HOME/slackbuilds/obsidian/obsidian/obsidian.info | grep '^VERSION=' | cut -d '"' -f 2)
	OBSIDIAN_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/development/obsidian/obsidian.info | grep '^VERSION=' | cut -d '"' -f 2)
		
	if [[ "$OBSIDIAN_LOCAL" != "$OBSIDIAN_GLOBAL" ]]; then
		rm -r $HOME/slackbuilds/obsidian
		mkdir -p $HOME/slackbuilds/obsidian
		
		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/obsidian/ https://slackbuilds.org/slackbuilds/15.0/development/obsidian.tar.gz
		tar -xvf $HOME/slackbuilds/obsidian/obsidian.tar.gz -C $HOME/slackbuilds/obsidian/

		# DECARGAR CODIGO FUENTE:
		FUENTE_OBSIDIAN=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/obsidian/obsidian/obsidian.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/obsidian/obsidian/ $FUENTE_OBSIDIAN

		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/obsidian/obsidian/obsidian.SlackBuild
		bash $HOME/slackbuilds/obsidian/obsidian/obsidian.SlackBuild
		upgradepkg /tmp/obsidian-*
	fi
fi

# LIBMINIZIP:
if [[ -f "$HOME/slackbuilds/libminizip/libminizip/libminizip.info" ]]; then

	LIBMINIZIP_LOCAL=$(cat $HOME/slackbuilds/libminizip/libminizip/libminizip.info | grep '^VERSION=' | cut -d '"' -f 2)
	LIBMINIZIP_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/libraries/libminizip/libminizip.info | grep '^VERSION=' | cut -d '"' -f 2)
	
	if [[ "$LIBMINIZIP_LOCAL" != "$LIBMINIZIP_GLOBAL" ]]; then
		rm -r $HOME/slackbuilds/libminizip
		mkdir -p $HOME/slackbuilds/libminizip
		
		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/libminizip/ https://slackbuilds.org/slackbuilds/15.0/libraries/libminizip.tar.gz
		tar -xvf $HOME/slackbuilds/libminizip/libminizip.tar.gz -C $HOME/slackbuilds/libminizip/

		# DESCARGAR CODIGO FUENTE:
		FUENTE_LIBMINIZIP=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/libminizip/libminizip/libminizip.info" | sed 's/"$//')
		wget -P $HOME/slackbuilds/libminizip/libminizip/ $FUENTE_LIBMINIZIP

		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/libminizip/libminizip/libminizip.SlackBuild
		bash $HOME/slackbuilds/libminizip/libminizip/libminizip.SlackBuild
		upgradepkg /tmp/libminizip-*
	fi
fi

# BOTAN:
if [[ -f "$HOME/slackbuilds/botan/Botan/Botan.info" ]]; then
	
	BOTAN_LOCAL=$(cat $HOME/slackbuilds/botan/Botan/Botan.info | grep '^VERSION=' | cut -d '"' -f 2)
	BOTAN_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/libraries/Botan/Botan.info | grep '^VERSION=' | cut -d '"' -f 2)

	if [[ "$BOTAN_LOCAL" != "$BOTAN_GLOBAL" ]]; then
		rm -r $HOME/slackbuilds/botan
		mkdir -p $HOME/slackbuilds/botan

		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/botan/ https://slackbuilds.org/slackbuilds/15.0/libraries/Botan.tar.gz
		tar -xvf $HOME/slackbuilds/botan/Botan.tar.gz -C $HOME/slackbuilds/botan/

		# DESCARGAR CODIGO FUENTE:
		FUENTE_BOTAN=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/botan/Botan/Botan.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/botan/Botan/ $FUENTE_BOTAN

		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/botan/Botan/Botan.SlackBuild
		bash $HOME/slackbuilds/botan/Botan/Botan.SlackBuild
		upgradepkg /tmp/Botan-*
	fi
fi

# KEEPASSXC
if [[ -f "$HOME/slackbuilds/keepassxc/keepassxc/keepassxc.info" ]]; then 

	KEEPASSXC_LOCAL=$(cat $HOME/slackbuilds/keepassxc/keepassxc/keepassxc.info | grep '^VERSION=' | cut -d '"' -f 2)
	KEEPASSXC_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/office/keepassxc/keepassxc.info | grep '^VERSION=' | cut -d '"' -f 2)
	
	if [[ "$KEEPASSXC_LOCAL" != "$KEEPASSXC_GLOBAL" ]]; then
		rm -r $HOME/slackbuilds/keepassxc
		mkdir -p $HOME/slackbuilds/keepassxc
		
		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/keepassxc/ https://slackbuilds.org/slackbuilds/15.0/office/keepassxc.tar.gz
		tar -xvf $HOME/slackbuilds/keepassxc/keepassxc.tar.gz -C $HOME/slackbuilds/keepassxc/

		# DESCARGAR CODIGO FUENTE:
		FUENTE_KEEPASSXC=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/keepassxc/keepassxc/keepassxc.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/keepassxc/keepassxc/ $FUENTE_KEEPASSXC

		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/keepassxc/keepassxc/keepassxc.SlackBuild
		bash $HOME/slackbuilds/keepassxc/keepassxc/keepassxc.SlackBuild
		upgradepkg /tmp/keepassxc-*
	fi 
fi

# BTOP:
if [[ -f "$HOME/slackbuilds/btop/btop/btop.info" ]]; then
	
	BTOP_LOCAL=$(cat $HOME/slackbuilds/btop/btop/btop.info | grep '^VERSION=' | cut -d '"' -f 2)
	BTOP_GLOBAL=$(curl -fsSL https://slackbuilds.org/slackbuilds/15.0/system/btop/btop.info | grep '^VERSION=' | cut -d '"' -f 2)

	if [[ "$BTOP_LOCAL" != "$BTOP_GLOBAL" ]]; then
		rm -r $HOME/slackbuilds/btop
		mkdir -p $HOME/slackbuilds/btop
		
		# DESCARGAR SLACKBUILD:
		wget -P $HOME/slackbuilds/btop/ https://slackbuilds.org/slackbuilds/15.0/system/btop.tar.gz
		tar -xvf $HOME/slackbuilds/btop/btop.tar.gz -C $HOME/slackbuilds/btop/
	
		# DESCARGAR CODIGO FUENTE:
		FUENTE_BTOP=$(grep -o 'https[^ ]*' "$HOME/slackbuilds/btop/btop/btop.info" | tail -n 1 | sed 's/"$//')
		wget -P $HOME/slackbuilds/btop/btop/ $FUENTE_BTOP
	
		# COMPILAR E INSTALAR:
		chmod +x $HOME/slackbuilds/btop/btop/btop.SlackBuild
		bash $HOME/slackbuilds/btop/btop/btop.SlackBuild
		upgradepkg /tmp/btop-*
	fi
fi