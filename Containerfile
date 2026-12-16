FROM ghcr.io/ublue-os/aurora-dx-nvidia-open:stable@ sha256:5e48092ad2d92229fc8bc12daa21964ff5b4b41846b90fa53deead89634839e6 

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
