ARG N8N_VERSION=stable

FROM alpine:latest AS alpine

FROM n8nio/n8n:${N8N_VERSION}
USER root

COPY --from=alpine /sbin/apk /sbin/
COPY --from=alpine /usr/lib/libapk.so* /usr/lib/
RUN apk add --no-cache ffmpeg python3 py3-pip deno \
    && pip3 install --no-cache-dir --break-system-packages yt-dlp \
    && rm -rf /var/cache/apk/* /root/.cache

USER node
RUN n8n --version && ffmpeg -version && yt-dlp --version

LABEL org.opencontainers.image.title="n8n" \
      org.opencontainers.image.description="n8n with ffmpeg and yt-dlp" \
      org.opencontainers.image.authors="garyellow" \
      org.opencontainers.image.source="https://github.com/garyellow/customized-n8n" \
      org.opencontainers.image.url="https://github.com/garyellow/customized-n8n"
