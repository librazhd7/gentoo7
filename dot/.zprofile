#!/bin/zsh

# initialize the per-user runtime directory when no session manager provides one
#if [ -z "$XDG_RUNTIME_DIR" ]; then
#  export XDG_RUNTIME_DIR="/run/user/$(id -u)"
#fi

# create the runtime directory with restrictive permissions when absent
#if [ ! -d "$XDG_RUNTIME_DIR" ]; then
#  mkdir -p -m 0700 "$XDG_RUNTIME_DIR"
#fi

# validate runtime directory ownership and enforce restrictive permissions
#if [ -d "$XDG_RUNTIME_DIR" ] && [ "$(stat -c '%u' "$XDG_RUNTIME_DIR" 2>/dev/null)" = "$(id -u)" ]; then
#  chmod 0700 "$XDG_RUNTIME_DIR"
#else
#  unset XDG_RUNTIME_DIR
#fi

# retain the default persistent user cache directory
#export XDG_CACHE_HOME="$HOME/.cache"

#if [ -z "$DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
#  exec startx
#  exec startplasma-wayland
#  exec start-hyprland
#fi

# prevent blank or gray java swing/awt windows caused by non-reparenting wayland compositors
export _JAVA_AWT_WM_NONREPARENTING="1"

# prefer native wayland rendering for gtk applications with xwayland fallback
export GDK_BACKEND="wayland,x11,*"

# route glfw text input through fcitx5 for consistent input method integration
#export GLFW_IM_MODULE="fcitx"

# use pipewire for sdl audio output
export SDL_AUDIODRIVER="pipewire"

# prefer native wayland video output with xwayland compatibility fallback
export SDL_VIDEODRIVER="wayland,x11"

# enable linux kernel ntsync synchronization primitives for reduced wine/proton overhead
export PROTON_USE_NTSYNC="1"
export WINE_NT_SYNC="1"

# prefer native wayland rendering for qt applications with xcb fallback through xwayland
export QT_QPA_PLATFORM="wayland;xcb"

# disable webkitgtk's dmabuf renderer to mitigate graphics corruption, flickering, and black screens
export WEBKIT_DISABLE_DMABUF_RENDERER="1"

# optionally define kde session identity variables when running outside a desktop environment
#export XDG_CURRENT_DESKTOP="KDE"
#export XDG_SESSION_DESKTOP="KDE"
#export XDG_SESSION_TYPE="wayland"
