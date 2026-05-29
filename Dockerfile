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
    -o /tmp/openmp.tar.gz
RUN tar -xzf /tmp/openmp.tar.gz -C ${OMP_HOME} --strip-components=1
RUN rm /tmp/openmp.tar.gz
RUN chmod +x ${OMP_HOME}/omp-server

COPY --chown=openmp:openmp . ${OMP_HOME}

RUN chown -R openmp:openmp ${OMP_HOME}

USER openmp

EXPOSE 7777/tcp
EXPOSE 7777/udp

CMD ["./omp-server"]