FROM ubuntu:24.04

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ffmpegthumbnailer \
        gir1.2-gnomedesktop-3.0 \
        heif-gdk-pixbuf \
        heif-thumbnailer \
        libgdk-pixbuf2.0-bin \
        librsvg2-common \
        python3-click \
        python3-gi \
        python3-loguru \
        python3-tqdm \
        shared-mime-info \
        webp-pixbuf-loader \
    && rm -rf /var/lib/apt/lists/*

# Pinned to a reviewed commit; the checksum fails the build if the file differs
ADD --chmod=644 --checksum=sha256:10e1969fe1164a5f98ce6c8443e658f1fc98ae2a7bb6046fc431399f322fb55c \
    https://raw.githubusercontent.com/tosiara/thumbnail-generator-ubuntu/7a8038d381a1d47f987a93b0d955f50e181a7894/thumbgen/thumbgen.py \
    /usr/local/lib/thumbgen.py

# GNOME runs each thumbnailer in a nested bubblewrap sandbox, which Docker blocks.
# SNAP_NAME tells it that it is already sandboxed, so bubblewrap is skipped.
ENV SNAP_NAME=docker \
    HOME=/tmp \
    XDG_CACHE_HOME=/cache \
    GSETTINGS_BACKEND=memory \
    PYTHONDONTWRITEBYTECODE=1

ENTRYPOINT ["python3", "/usr/local/lib/thumbgen.py"]
CMD ["--help"]

