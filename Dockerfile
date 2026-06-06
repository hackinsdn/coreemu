FROM linuxserver/webtop:debian-xfce

# if you dont have the binaries or want to build them yourself, see Dockerfile.build
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates xterm psmisc \
        python3 python3-tk python3-venv python3-pip wget iproute2 iputils-ping \
        curl tcpdump vim wireshark isc-dhcp-client traceroute hping3 socat \
 && python3 -m pip install uploadserver


RUN --mount=type=bind,source=./dist,target=/mnt \
    cd /mnt \
 && apt install -y ./core_9.2.1_amd64.deb

RUN --mount=type=bind,source=./dist,target=/mnt \
    cd /mnt \
 && apt install -y ./quagga-mr_*.deb \
 && cd /usr/lib/quagga \
 && for prog in *; do ln -s /usr/lib/quagga/$prog /usr/sbin/$prog; done

RUN --mount=type=bind,source=./dist,target=/mnt \
    cd /mnt \
 && apt install -y ./emane-debs/*.deb

COPY files/ /

RUN chown -R abc:abc /config
