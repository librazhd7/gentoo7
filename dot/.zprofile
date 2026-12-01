#!/bin/zsh

#if [ -z "$XDG_RUNTIME_DIR" ]; then
#  export XDG_RUNTIME_DIR=/run/user/$(id -u)
#  if ! [ -d "$XDG_RUNTIME_DIR" ]; then
#    mkdir -pm 0700 "$XDG_RUNTIME_DIR"
#  fi
#fi

#if [ ${LOGNAME} ]; then
#  export XDG_CACHE_HOME=/run/user/$(id -u)/cache
#fi

#if [ -z "$DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
#  exec startx
#  exec startplasma-wayland
#  exec start-hyprland
#fi

# prevent blank/gray windows in java swing/awt apps on wayland and tiling wm's
export _JAVA_AWT_WM_NONREPARENTING="1"

# prefer native wayland for gtk3/gtk4 apps, falling back to xwayland if unsupported
export GDK_BACKEND="wayland,x11,*"

# use ibus input method framework for glfw apps (e.g., kitty)
export GLFW_IM_MODULE="ibus"

# route sdl audio through pipewire and prefer native wayland video with x11 fallback
export SDL_AUDIODRIVER="pipewire"
export SDL_VIDEODRIVER="wayland,x11"

# enable Linux kernel ntsync primitives for lower cpu overhead in wine/proton games
export PROTON_USE_NTSYNC="1"
export WINE_NT_SYNC="1"

# force qt applications to use native wayland, falling back to xcb (xwayland)
export QT_QPA_PLATFORM="wayland;xcb"

# prevent black screens/flickering in 'webkitgtk' apps
export WEBKIT_DISABLE_DMABUF_RENDERER="1"

# keep commented unless using a bare wm
#export XDG_CURRENT_DESKTOP="KDE"
#export XDG_SESSION_DESKTOP="KDE"
#export XDG_SESSION_TYPE="wayland"
