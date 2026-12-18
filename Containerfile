FROM ghcr.io/ublue-os/aurora-dx-nvidia-open:stable@sha256:a67f4a62e85ef91a7a5c70ac07eb19b6222776dbd3eadf33263f2c3ab2bc2377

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
