FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl git python3-pil xz-utils \
    && rm -rf /var/lib/apt/lists/*

COPY get_toolchain.sh /tmp/
RUN sh /tmp/get_toolchain.sh /opt/jieli
COPY get_ac79_sdk.sh /tmp/
RUN sh /tmp/get_ac79_sdk.sh /opt/ac79-sdk

ENV JIELI_TOOLCHAIN=/opt/jieli/toolchain \
    AC79_SDK=/opt/ac79-sdk
