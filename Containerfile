FROM ghcr.io/ublue-os/aurora-dx-nvidia-open:stable@sha256:f609e84844932329db9f7af3e23697128446b20936f48518617910413a020fee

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
