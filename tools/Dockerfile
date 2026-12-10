FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl git python3-pil xz-utils \
    && rm -rf /var/lib/apt/lists/*

COPY get_toolchain.sh /tmp/get_toolchain.sh
RUN sh /tmp/get_toolchain.sh /opt/jieli

RUN git clone --depth 1 --branch AC79NN_SDK_V1.2.1_2023-12-13 \
    https://gitee.com/Jieli-Tech/fw-AC79_AIoT_SDK.git /opt/ac79-sdk

ENV JIELI_TOOLCHAIN=/opt/jieli/toolchain \
    AC79_SDK=/opt/ac79-sdk
