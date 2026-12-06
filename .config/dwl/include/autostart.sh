#!/usr/bin/env bash

# dwl's IPC patch handles compositor status separately.
# Close stdin so dwl's startup process doesn't wait for
# an external status consumer.
# exec <&-

/usr/lib/polkit-kde-authentication-agent-1 &
dunst &
wl-paste --watch cliphist store &
garuda-system-maintenance &
"$HOME/.config/.scripts/ut-bluelight" &
"$HOME/.config/.scripts/ut-save-env" &
# Wallpaper daemon, then initialize wallpaper.
# --taking out wallpaper which can be added
# later during the session
# awww-daemon &
# sleep 1
# "$HOME/.config/.scripts/ut-wallpaper" --init &
# "$HOME/.config/.scripts/wb-launch" &
swayidle -w \
    timeout 600 'swaylock -f' \
    timeout 1200 'wlopm --off \*' \
    resume 'wlopm --on \*' \
    before-sleep 'swaylock -f' &
bluetoothctl connect 00:12:6F:DB:0A:DD &
pactl set-card-profile bluez_card.00_12_6F_DB_0A_DD a2dp-sink-sbc_xq

if [[ ! "$UWSM_SESSION" ]]; then
    echo "POPULATING ENVIRONMENT for DWL"
    # =====================================================
    # -----------------------------------------------------
    # ENVIRONMENT VARIABLES
    # -----------------------------------------------------
    # =====================================================
    export GTK2_RC_FILES=$HOME/.gtkrc-2.0

    # SESSION
    export XDG_SESSION_DESKTOP=dwl
    export XDG_CURRENT_DESKTOP=DWL
    export UWSM_SESSION_TYPE=

    # USER PREFERENCES
    export UWSM_SESSION=false

    # GTK
    # only start firefox in wayland mode and no other GTK apps
    export MOZ_ENABLE_WAYLAND=1
    # fixes firefox is already running, but is not responding
    export MOZ_DBUS_REMOTE=1
    export MOZ_WAYLAND_USE_VAAPI=1
    # GTK: Use wayland if available. If not: try x11, then any other GDK backend.
    export GDK_BACKEND=wayland,x11
    # export GDK_SCALE,2

    # ELEMENTARY
    export ECORE_EVAS_ENGINE=wayland-egl
    export ELM_ENGINE=wayland_egl

    # JAVA
    export NO_AT_BRIDGE=1
    export BEMENU_BACKEND=wayland

    # SDL
    # This can prevent programs from starting old sdl games.
    # Therefore, this should be set per app instead of globally.
    export SDL_VIDEODRIVER=wayland

    # QT
    export QT_QPA_PLATFORMTHEME=qt6ct
    export QT_QPA_PLATFORM=wayland
    # Disables window decorations on Qt applications
    export QT_WAYLAND_DISABLE_WINDOWDECORATION=1
    # export QT_STYLE_OVERRIDE,kvantum

fi
