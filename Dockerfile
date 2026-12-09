# Image that only carries the Stats macOS installer.
FROM scratch
ARG FILE=Stats.dmg
COPY ${FILE} /
LABEL org.opencontainers.image.source="https://github.com/aston668334/stats" \
      org.opencontainers.image.description="Stats (exelban/stats) macOS installer mirror" \
      org.opencontainers.image.licenses="MIT"
