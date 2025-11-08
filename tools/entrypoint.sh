#!/bin/sh

rm -rf /tmp/.X* /tmp/.vnc* /root/.vnc/*

# Set VNC password
mkdir -p /root/.vnc
echo "password" | vncpasswd -f > /root/.vnc/passwd
chmod 600 /root/.vnc/passwd

# Create xstartup file for XFCE4
cat > /root/.vnc/xstartup << EOF
#!/bin/bash
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
startxfce4
EOF
chmod +x /root/.vnc/xstartup

# Start VNC server
vncserver :1

# Start noVNC
/usr/share/novnc/utils/launch.sh --vnc localhost:5901 --listen 6080 &

if [ ! -z "$@" ];then
    exec "$@"
else
    # Keep the container running and VNC/noVNC active
    while true; do
        sleep 1
    done
fi


