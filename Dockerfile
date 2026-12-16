FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    HOME=/home/reticulum

WORKDIR /opt/reticulum

COPY setup.py README.md LICENSE ./
COPY RNS/ ./RNS/
COPY CRNS/ ./CRNS/

RUN python -m pip install --no-cache-dir . \
    && groupadd --system reticulum \
    && useradd --system --gid reticulum --home-dir "$HOME" --create-home --shell /usr/sbin/nologin reticulum \
    && mkdir -p "$HOME/.reticulum" \
    && chown -R reticulum:reticulum "$HOME"

LABEL org.opencontainers.image.title="Reticulum Network Stack" \
      org.opencontainers.image.description="Cryptography-based networking stack" \
      org.opencontainers.image.licenses="Reticulum License"

USER reticulum
VOLUME ["/home/reticulum/.reticulum"]
STOPSIGNAL SIGINT

ENTRYPOINT ["rnsd"]
