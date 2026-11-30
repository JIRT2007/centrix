#!/bin/bash
clear
cat << "EOF"

    ██████╗███████╗███╗   ██╗████████╗██████╗ ██╗██╗  ██╗
   ██╔════╝██╔════╝████╗  ██║╚══██╔══╝██╔══██╗██║╚██╗██╔╝
   ██║     █████╗  ██╔██╗ ██║   ██║   ██████╔╝██║ ╚███╔╝ 
   ██║     ██╔══╝  ██║╚██╗██║   ██║   ██╔══██╗██║ ██╔██╗ 
   ╚██████╗███████╗██║ ╚████║   ██║   ██║  ██║██║██╔╝ ██╗
    ╚═════╝╚══════╝╚═╝  ╚═══╝   ╚═╝   ╚═╝  ╚═╝╚═╝╚═╝  ╚═╝     
*----------------------------------------------------------*
| Welcome to Centrix !!                                    |                  
| This is not an operating system, it is a customization   |
| for GNU/Linux with Xfce desktop enviroment.              |
|                                                          |
| Developed by JIRT2007.                                   |
| https://github.com/JIRT2007                              |
*----------------------------------------------------------*
| [y] INSTALL Centrix.                                     |
| [n] EXIT.                                                |
*----------------------------------------------------------*
EOF

read -p "Enter your order: " optionMAIN
case $optionMAIN in

	[yY])
	mkdir -p $HOME/.config/xfce4/terminal

cat > ~/.config/xfce4/terminal/terminalrc << 'EOF'
[Configuration]
FontName=JetBrains Mono 12
MiscDefaultGeometry=90x25
MiscMenubarDefault=FALSE
ScrollingBar=TERMINAL_SCROLLBAR_NONE
TitleInitial=Terminal
TitleMode=TERMINAL_TITLE_HIDE
ColorBackground=#131313131a1a
ColorForeground=#a9a9b1b1d6d6
ColorPalette=rgb(44,45,76);rgb(247,118,142);rgb(185,242,124);rgb(224,175,104);rgb(122,162,247);rgb(187,154,247);rgb(13,185,215);rgb(169,177,214);rgb(44,45,76);rgb(247,118,142);rgb(185,242,124);rgb(224,175,104);rgb(122,162,247);rgb(187,154,247);rgb(13,185,215);rgb(169,177,214)
EOF

	# GIT CONFIGURATION
	echo ""
	read -p "You want to configure Git? [y/n] " optionGIT
	    case $optionGIT in
    	    [yY])
        	read -p "Git name: " gitNAME
        	read -p "Git email: " gitEMAIL
			echo "[Wait...]"
    	    		sleep 1
    		git config --global user.name "$gitNAME"
    		git config --global user.email "$gitEMAIL"
            		echo "[Done!]"
            		sleep 1
    	    ;;
	
	   [nN])
    	   ;;

    	   *)
    	   echo "Order not found."
    	   sleep 1
    	   ;;
	esac
	
	"$HOME/centrix/SCRIPTS/software.sh"
	
	DISTRO=$(. /etc/os-release && echo "$ID")
	case $DISTRO in
		arch|debian|devuan)
			"$HOME/centrix/SCRIPTS/keybindings.sh"
			"$HOME/centrix/SCRIPTS/desktop.sh"
		sleep 1
		    echo "[INSTALLATION COMPLETE]"
	    	sleep 1
		    echo "[THE SYSTEM WILL BE RESTART IN 3 SECONDS]"
	    	sleep 3
		    sudo reboot now
		;;

		slackware)
			"$HOME/centrix/SCRIPTS/slack_keybindings.sh"
			"$HOME/centrix/SCRIPTS/slack_desktop.sh"
		sleep 1
		    echo "[INSTALLATION COMPLETE]"
	    	sleep 1
		    echo "[THE SYSTEM WILL BE RESTART IN 3 SECONDS]"
	    	sleep 3
			reboot	
		;;
	esac

	;;

	[nN])
	clear
	exit 0
	;;

	*)
	echo "Order not found."
	sleep 1
	;;
esac
