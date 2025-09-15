FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Sử dụng mirror để tăng tốc độ tải gói
RUN sed -i 's/archive.ubuntu.com/mirror.xtom.com.hk/g' /etc/apt/sources.list

# Cài đặt chỉ các gói thực sự cần thiết
RUN apt-get update && apt-get install -y --no-install-recommends \
    xfce4 \
    xfce4-terminal \
    tigervnc-standalone-server \
    dbus-x11 \
    x11-utils \
    firefox \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Thiết lập VNC (mật khẩu: password)
RUN mkdir -p /root/.vnc && \
    echo "password" | vncpasswd -f > /root/.vnc/passwd && \
    chmod 600 /root/.vnc/passwd && \
    echo '#!/bin/sh\nunset SESSION_MANAGER\nunset DBUS_SESSION_BUS_ADDRESS\nexec startxfce4' > /root/.vnc/xstartup && \
    chmod +x /root/.vnc/xstartup

EXPOSE 5901

CMD ["vncserver", ":1", "-geometry", "1280x720", "-depth", "24", "-localhost", "no", "-fg"]