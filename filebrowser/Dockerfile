FROM alpine:latest AS builder

ARG TARGETARCH
ARG VERSION=2.63.23

RUN apk --update add wget; \
    wget -qO- https://github.com/xiaokaixuan/filebrowser/releases/download/v${VERSION}/linux-${TARGETARCH}-filebrowser.tar.gz | tar zx -C / filebrowser; \
    chmod a+x filebrowser
    
FROM busybox:musl

COPY .docker.json /.filebrowser.json
COPY --from=builder /filebrowser /filebrowser

VOLUME /srv
EXPOSE 80

ENTRYPOINT ["/filebrowser", "-c", "/.filebrowser.json"]

