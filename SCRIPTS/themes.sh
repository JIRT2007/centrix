#!/bin/bash

cat << "EOF"

 ████████╗██╗  ██╗███████╗███╗   ███╗███████╗███████╗
 ╚══██╔══╝██║  ██║██╔════╝████╗ ████║██╔════╝██╔════╝
    ██║   ███████║█████╗  ██╔████╔██║█████╗  ███████╗
    ██║   ██╔══██║██╔══╝  ██║╚██╔╝██║██╔══╝  ╚════██║
    ██║   ██║  ██║███████╗██║ ╚═╝ ██║███████╗███████║
    ╚═╝   ╚═╝  ╚═╝╚══════╝╚═╝     ╚═╝╚══════╝╚══════╝
*====================================================*
| [1] Tokyo Night.                                   |
| [2] Red Ares.                                      |
*====================================================* 
| [0] EXIT.                                          |
*====================================================*

EOF

read -p "Enter your order: " optionMAIN
case $optionMAIN in

	1)
cat > ~/.config/xfce4/terminal/terminalrc << 'EOF'
[Configuration]
FontName=JetBrainsMono Nerd Font 12
MiscDefaultGeometry=90x25
MiscMenubarDefault=FALSE
ScrollingBar=TERMINAL_SCROLLBAR_NONE
TitleInitial=Terminal
TitleMode=TERMINAL_TITLE_HIDE
ColorBackground=#131313131a1a
ColorForeground=#a9a9b1b1d6d6
ColorPalette=rgb(44,45,76);rgb(247,118,142);rgb(185,242,124);rgb(224,175,104);rgb(122,162,247);rgb(187,154,247);rgb(13,185,215);rgb(169,177,214);rgb(44,45,76);rgb(247,118,142);rgb(185,242,124);rgb(224,175,104);rgb(122,162,247);rgb(187,154,247);rgb(13,185,215);rgb(169,177,214)
EOF

	# WALLPAPER:
	WALL=$HOME/.centrix/DESIGN/wallpaper.png
	for mon in $(xrandr --query | awk '/ connected/{print $1}'); do
		for ws in 0 1 2 3; do
			xfconf-query -c xfce4-desktop -n -t string -p "/backdrop/screen0/monitor${mon}/workspace${ws}/last-image" -s "$WALL"
		done
	done

	xfconf-query -c xfce4-panel -p /panels/panel-1/background-rgba --create -t double -s 0.07451 -t double -s 0.07451 -t double -s 0.10196 -t double -s 1.0
	;;

	2)
cat > ~/.config/xfce4/terminal/terminalrc << 'EOF'
[Configuration]
FontName=JetBrainsMono Nerd Font 12
MiscDefaultGeometry=90x25
MiscMenubarDefault=FALSE
ScrollingBar=TERMINAL_SCROLLBAR_NONE
TitleInitial=Terminal
TitleMode=TERMINAL_TITLE_HIDE
ColorBackground=#0E0E0E
ColorForeground=#F2EDEE
ColorPalette=rgb(0,0,0);rgb(221,44,47);rgb(189,31,33);rgb(230,96,99);rgb(172,28,30);rgb(213,62,62);rgb(184,33,33);rgb(242,237,238);rgb(0,0,0);rgb(221,44,47);rgb(189,31,33);rgb(230,96,99);rgb(172,28,30);rgb(213,62,62);rgb(184,33,33);rgb(242,237,238)
EOF

	# WALLPAPER:
	WALL=$HOME/.centrix/DESIGN/wallpaper2.png
	for mon in $(xrandr --query | awk '/ connected/{print $1}'); do
		for ws in 0 1 2 3; do
			xfconf-query -c xfce4-desktop -n -t string -p "/backdrop/screen0/monitor${mon}/workspace${ws}/last-image" -s "$WALL"
		done
	done

	xfconf-query -c xfce4-panel -p /panels/panel-1/background-rgba --create -t double -s 0.05490 -t double -s 0.05490 -t double -s 0.05490 -t double -s 1.0

	;;

	0)
	clear
	exit 0
	;;

	*)
	echo "Order not found."
	sleep 1
	;;
esac
