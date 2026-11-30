#!/bin/bash

DISTRO=$(. /etc/os-release && echo "$ID") 
case $DISTRO in

#################
### SLACKWARE ###
#################
slackware)
	# EJECUCION DE SCRIPT COMO ROOT:
	if [ "$(id -u)" -ne 0 ]; then
    	    exec su -c "exec bash $(printf '%q' "$0") $(printf '%q ' "$@")"
	fi

	########################################
	### PROGRAMAS REPOSITORIOS SLACKWARE ###
	########################################

	# ACTUALIZAR SISTEMA:
	slackpkg update #&& slackpkg upgrade-all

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
		wget -P $HOME/slackbuilds/qemu/qemu/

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
;;

#####################
### DEBIAN/DEVUAN ###
#####################
debian|devuan)
	if [ "$(id -u)" -ne 0 ]; then
 	   exec sudo "$0" "$@"
	fi	
	
	mkdir -p $HOME/.config/alacritty
	mkdir -p $HOME/.config/fastfetch
	apt update
	apt upgrade -y

        # SOFTWARE A BORRAR:
	    apt purge -y debian-reference- \
		libreoffice-* \
		quodlibet \
		xarchiver \
		synaptic \
		exfalso \
		xfburn \
		xterm \
		xsane \
		nano \
		lynx
    	
	   apt autoremove -y

	# SOFTWARE A INSTALAR:
	    apt install -y xfce4-whiskermenu-plugin \
		xfce4-screenshooter \
		xfce4-appfinder \
		fonts-jetbrains-mono \
		gnome-themes-extra \
		papirus-icon-theme \
		keepassxc \
		fastfetch \
		alacritty \
		blueman \
		tmux \
		curl \
		wget \
		btop \
		vim

	# FreePASCAL 
	    echo ""
	    read -p "You want to install FreePascal Compiler? [y/n] " optionFPC
    	    case $optionFPC in
		[yY])
		apt install -y fpc
		;;
	
		[nN])
		;;
	
		*)
		echo "Order not found."
		sleep 1
		;;
    	    esac

	# KVM/QEMU
	    echo ""
	    read -p "You want to install KVM/Qemu? [y/n] " optionQEMU
    	    case $optionQEMU in
		[yY]) 	
		apt install -y qemu-system-x86
		mkdir -p ISOs/VMs
		;;
	
		[nN])
		;;
	
		*)
		echo "Order not found."
		sleep 1
		;;
    	    esac

	# DISCORD
	    echo ""
	    read -p "You want to install Discord? [y/n] " optionDISCORD
    	    case $optionDISCORD in
		[yY])
		wget -O discord.deb "https://discord.com/api/download?platform=linux&format=deb"
		apt install -y ./discord.deb
		rm discord.deb
		;;
	
		[nN])
		;;
	
		*)
		echo "Order not found."
		sleep 1
		;;
    	    esac

	# SPOTIFY
	    echo ""
	    read -p "You want to install Spotify? [y/n] " optionSPOTIFY
    	    case $optionSPOTIFY in
		[yY])
		curl -sS https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.asc | sudo gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/spotify.gpg
		echo "deb https://repository.spotify.com stable non-free" | sudo tee /etc/apt/sources.list.d/spotify.list
		apt update && apt upgrade && apt install -y spotify-client
		;;
	
		[nN])
		;;
	
		*)
		echo "Order not found."
		sleep 1
		;;
    	    esac

	# VSCODIUM
	    echo ""
	    read -p "You want to install VSCodium? [y/n] " optionVSCODIUM
    	    case $optionVSCODIUM in
		[yY])
		VSCODIUM=$(curl -s https://api.github.com/repos/vscodium/vscodium/releases/latest | grep -Po '"tag_name": "\K[^"]*')
		wget -O vscodium.deb "https://github.com/VSCodium/vscodium/releases/download/${VSCODIUM}/codium_${VSCODIUM}_amd64.deb"
		apt install -y ./vscodium.deb
		rm vscodium.deb
		;;
	
		[nN])
		;;
	
		*)
		echo "Order not found."
		sleep 1
		;;
	    esac

	# OBSIDIAN
	    echo ""
	    read -p "You want to install Obsidian? [y/n] " optionOBSIDIAN
    	    case $optionOBSIDIAN in
		[yY])
		OBSIDIAN=$(curl -s https://api.github.com/repos/obsidianmd/obsidian-releases/releases/latest | grep -Po '"tag_name": "v\K[^"]*')
		wget -O obsidian.deb "https://github.com/obsidianmd/obsidian-releases/releases/latest/download/obsidian_${OBSIDIAN}_amd64.deb"
		apt install -y ./obsidian.deb
		rm obsidian.deb
		;;

		[nN])
		;;

		*)
		echo "Order not found."
		sleep 1
		;;
	    esac
;;

#################
### ARCHLINUX ###
#################
arch)
	if [ "$(id -u)" -ne 0 ]; then
 	   exec sudo "$0" "$@"
	fi

	mkdir -p $HOME/.config/alacritty
	mkdir -p $HOME/.config/fastfetch
	pacman -Syu --noconfirm

	# SOFTWARE A BORRAR:
	    pacman -Rns xarchiver \
		mousepad \
		xfburn \
		nano \
		htop --noconfirm

	# SOFTWARE A INSTALAR:
	    pacman -S --needed xfce4-whiskermenu-plugin \
		xfce4-screenshooter \
		ttf-jetbrains-mono \
		gnome-themes-extra \
		papirus-icon-theme \
		xfce4-appfinder \
		xorg-xrandr \
		keepassxc \
		fastfetch \
		alacritty \
		firefox \
		blueman \
		tmux \
		btop \
		vim --noconfirm

	# FreePASCAL
	    echo ""
	    read -p "You want to install FreePascal Compiler? [y/n] " optionFPC
    	    case $optionFPC in
		[yY])
		pacman -S fpc --noconfirm
		;;
	
		[nN])
		;;
	
		*)
		echo "Order not found."
		sleep 1
		;;
    	    esac
	
	# KVM/QEMU
	    echo ""
	    read -p "You want to install KVM/Qemu? [y/n] " optionQEMU
    	    case $optionQEMU in
		[yY])
		pacman -S qemu-full --noconfirm
		;;
	
		[nN])
		;;
	
		*)
		echo "Order not found."
		sleep 1
		;;
    	    esac

	# DISCORD
	    echo ""
	    read -p "You want to install Discord? [y/n] " optionDISCORD
    	    case $optionDISCORD in
		[yY])
		pacman -S discord --noconfirm	
		;;
	
		[nN])
		;;
	
		*)
		echo "Order not found."
		sleep 1
		;;
    	    esac

	# SPOTIFY
	    echo ""
	    read -p "You want to install Spotify? [y/n] " optionSPOTIFY
    	    case $optionSPOTIFY in
		[yY])
		pacman -S spotify-launcher --noconfirm
		;;
	
		[nN])
		;;
	
		*)
		echo "Order not found."
		sleep 1
		;;
    	    esac

	# OBSIDIAN
	    echo ""
	    read -p "You want to install Obsidian? [y/n] " optionOBSIDIAN
    	    case $optionOBSIDIAN in
		[yY])
		pacman -S obsidian --noconfirm
		;;

		[nN])
		;;

		*)
		echo "Order not found."
		sleep 1
		;;
	    esac

;;
esac
