#!/bin/bash

# TERMINAL:
xfconf-query -c xfce4-keyboard-shortcuts -p "/commands/custom/<Alt>q" --create -t string -s "alacritty"

# XFCE4-APPFINDER:
xfconf-query -c xfce4-keyboard-shortcuts -p "/commands/custom/<Alt>w" --create -t string -s "xfce4-appfinder"

# ESTRUCTURACIÓN DE VENTANAS:
for k in KP_Left KP_Right KP_Up KP_Down KP_Home KP_End KP_Page_Up KP_Next; do
	xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Super>$k" -r 2>/dev/null
done

xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Alt>c" --create -t string -s "close_window_key"
xfconf-query -c xfce4-keyboard-shortcuts -n -p '/xfwm4/custom/<Alt>Left'  -t string -s tile_left_key
xfconf-query -c xfce4-keyboard-shortcuts -n -p '/xfwm4/custom/<Alt>Right' -t string -s tile_right_key
xfconf-query -c xfce4-keyboard-shortcuts -n -p '/xfwm4/custom/<Alt>Up'    -t string -s maximize_window_key

# MOVER VENTANAS ENTRE WORKSPACES:
#xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Alt><Shift>1" -n -t string -s "move_window_workspace_1_key"
#xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Alt><Shift>2" -n -t string -s "move_window_workspace_2_key"
#xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Alt><Shift>3" -n -t string -s "move_window_workspace_3_key"
#xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Alt><Shift>4" -n -t string -s "move_window_workspace_4_key"

# MOVERME ENTRE WORKSPACES:
xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Alt>1" -n -t string -s "workspace_1_key"
xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Alt>2" -n -t string -s "workspace_2_key"
xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Alt>3" -n -t string -s "workspace_3_key"
xfconf-query -c xfce4-keyboard-shortcuts -p "/xfwm4/custom/<Alt>4" -n -t string -s "workspace_4_key"
