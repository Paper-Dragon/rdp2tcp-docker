FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Shanghai

RUN set -ex && \
    apt update && \
    apt install -y xvfb \
                       freerdp2-x11 \
                       xdotool \
                       wget \
                       unzip \
                       ca-certificates \
                       python3 \
                       python-is-python3 \
                       openssl \
                       ppp \
                       iptables \
                       xclip \
                       tigervnc-standalone-server \
                       novnc \
                       xfce4 \
                       xfce4-terminal \
                       thunar \
                       mousepad \
                       lightdm \
                       xterm

              
RUN set -ex && \
    wget https://github.com/Paper-Dragon/rdp2tcp/releases/download/v0.0.1/rdp2tcp.zip && \
    unzip rdp2tcp.zip -d rdp2tcp && \
    mv rdp2tcp /opt && \
    rm rdp2tcp.zip && \
    chmod +x /opt/rdp2tcp/rdp2tcp-client-linux/rdp2tcp

RUN set -ex && \
    wget https://github.com/Paper-Dragon/provider/archive/refs/tags/v0.0.1.zip && \
    unzip v0.0.1.zip && \
    mv provider-0.0.1 /opt && \
    rm v0.0.1.zip

COPY ./tools /opt/tools
COPY wiki.md /root/Desktop/

RUN chmod -Rf +x /opt/tools
EXPOSE 6080
ENTRYPOINT ["/opt/tools/entrypoint.sh"]
