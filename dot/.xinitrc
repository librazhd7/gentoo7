#!/bin/sh

# define the system-wide x initialization directory
xinitdir=/etc/X11/xinit

# merge system-wide x resources, enabling cpp preprocessing when available
if [ -f "$xinitdir/Xresources" ]; then
  if [ -x /usr/bin/cpp ] ; then
    xrdb -merge "$xinitdir/Xresources"
  else
    xrdb -nocpp -merge "$xinitdir/Xresources"
  fi
fi

# apply system-wide keyboard mappings when an xmodmap configuration exists
if [ -f "$xinitdir/Xmodmap" ]; then
  xmodmap "$xinitdir/Xmodmap"
fi

# merge user-specific x resources, overriding conflicting system-wide defaults
if [ -f "$HOME/.Xresources" ]; then
  if [ -x /usr/bin/cpp ] ; then
    xrdb -merge "$HOME/.Xresources"
  else
    xrdb -nocpp -merge "$HOME/.Xresources"
  fi
fi

# apply user-specific keyboard mappings, overriding conflicting system-wide mappings
if [ -f "$HOME/.Xmodmap" ]; then
  xmodmap "$HOME/.Xmodmap"
fi

# source executable initialization scripts from the system-wide xinitrc.d directory
if [ -d "$xinitdir"/xinitrc.d ] ; then
  for f in "$xinitdir/xinitrc.d"/?* ; do
    [ -x "$f" ] && . "$f"
  done
  unset f
fi

# configure nvidia as the output source provider for the modesetting display provider
xrandr --setprovideroutputsource modesetting NVIDIA-0

# automatically activate connected displays and apply their preferred display modes
xrandr --auto

# launch the icewm session and replace the current shell process
exec icewm-session
