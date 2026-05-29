FROM debian:bookworm-slim

ARG OMP_VERSION=1.5.8.3079
ARG OMP_ARCH=x86

ENV OMP_HOME=/opt/openmp
ENV SERVER_PORT=7777

RUN dpkg --add-architecture i386 \
    && apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    tar \
    unzip \
    libc6:i386 \
    libstdc++6:i386 \
    libssl3:i386 \
    libatomic1:i386 \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -r -s /usr/sbin/nologin openmp \
    && mkdir -p ${OMP_HOME}

WORKDIR ${OMP_HOME}

RUN curl -L \
    "https://github.com/openmultiplayer/open.mp/releases/download/v${OMP_VERSION}/open.mp-linux-${OMP_ARCH}.tar.gz" \
    -o /tmp/openmp.tar.gz \
    && tar -xzf /tmp/openmp.tar.gz -C ${OMP_HOME} --strip-components=1 \
    && rm /tmp/openmp.tar.gz \
    && chmod +x ${OMP_HOME}/omp-server \
    && mkdir -p ${OMP_HOME}/plugins \
    && curl -L "https://github.com/pBlueG/SA-MP-MySQL/releases/download/R41-4/mysql-R41-4-Debian-static.tar.gz" \
        | tar -xzf - -C /tmp \
    && cp /tmp/mysql-R41-4-Debian/plugins/mysql.so ${OMP_HOME}/plugins/ \
    && cp /tmp/mysql-R41-4-Debian/log-core.so ${OMP_HOME}/ \
    && curl -L "https://github.com/samp-incognito/samp-streamer-plugin/releases/download/v2.9.6/samp-streamer-plugin-2.9.6.zip" \
        -o /tmp/streamer.zip \
    && unzip -j /tmp/streamer.zip "plugins/streamer.so" -d ${OMP_HOME}/plugins/ \
    && curl -L "https://github.com/Y-Less/sscanf/releases/download/v2.13.8/sscanf-2.13.8-linux.tar.gz" \
        | tar -xzf - -C /tmp \
    && cp /tmp/plugins/sscanf.so ${OMP_HOME}/plugins/ \
    && rm -rf /tmp/mysql-R41-4-Debian /tmp/streamer.zip /tmp/plugins

COPY --chown=openmp:openmp . ${OMP_HOME}

RUN chown -R openmp:openmp ${OMP_HOME}

USER openmp

EXPOSE 7777/tcp
EXPOSE 7777/udp

CMD ["./omp-server"]