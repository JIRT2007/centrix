#!/bin/bash

# cp $HOME/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-panel.xml $HOME/centrix/SCRIPTS/XFCE4_CONFIG/xfce4-panel_dark.xml

mkdir -p $HOME/.config/alacritty

cp $HOME/centrix/DESIGN/bashrc $HOME/.bashrc
cp $HOME/centrix/DESIGN/alacritty_dark.toml $HOME/.config/alacritty/alacritty.toml
cp $HOME/centrix/SCRIPTS/XFCE4_CONFIG/xfce4-panel_dark.xml $HOME/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-panel.xml

# WALLPAPER:
WALL=$HOME/.centrix/DESIGN/wallpaper_dark.png
for mon in $(xrandr --query | awk '/ connected/{print $1}'); do
	for ws in 0 1 2 3; do
		xfconf-query -c xfce4-desktop -n -t string -p "/backdrop/screen0/monitor${mon}/workspace${ws}/last-image" -s "$WALL"
	done
done

# WORKSPACES:
xfconf-query -c xfwm4 -p /general/scroll_workspaces -s false
	
# TIPOGRAFIAS:
xfconf-query -c xsettings -p /Gtk/FontName -s "JetBrains Mono 10"
	
# APLICAR PAQUETE DE ICONOS:
xfconf-query -c xsettings -p /Net/IconThemeName -s "Papirus"
xfconf-query -c xsettings -p /Net/ThemeName -s "Adwaita-dark"
	
# NO ICONOS EN ESCRITORIO:
xfconf-query -c xfce4-desktop -p /desktop-icons/style -t int -s 0 --create
	
# COMPOSICION  DE VENTANAS:
xfconf-query -c xfwm4 -p /general/theme -s "Adwaita-dark"
xfconf-query -c xfwm4 -p /general/title_font -s "JetBrains Mono Bold 10"
xfconf-query -c xfwm4 -p /general/title_alignment --create -t string -s "left"
xfconf-query -c xfwm4 -p /general/button_layout -s "|HMC"
xfconf-query -c xfwm4 -p /general/tile_on_move
xfconf-query -c xfwm4 -p /general/click_to_focus -s false

xfce4-panel -r
