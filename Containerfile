FROM ghcr.io/ublue-os/aurora-dx-nvidia-open:stable@sha256:1b6a0cdfdb51980797a9362bc25eff3a13b305a2c76f3b2305d4c71d53f02ae2

ENV FX_CAST_VERSION="0.3.0"

RUN --mount=type=bind,source=/,target=/ctx,readonly \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    pushd /ctx && \
    bash ./build_scripts/call_python.bash build && \
    bash ./build_scripts/call_python.bash cleanup && \
    popd

RUN bootc container lint --fatal-warnings --no-truncate
