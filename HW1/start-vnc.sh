#!/bin/bash

# Khởi động DBus
mkdir -p /var/run/dbus
dbus-daemon --config-file=/usr/share/dbus-1/system.conf --print-address

# Khởi động VNC server
vncserver :1 -geometry 1280x720 -depth 24 -localhost no

# Giữ container chạy
tail -f /dev/null