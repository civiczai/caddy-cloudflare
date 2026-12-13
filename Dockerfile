ARG CADDY_VERSION=2
FROM --platform=$BUILDPLATFORM caddy:2-builder AS builder
ARG CADDY_VERSION
ARG CLOUDFLARE_PLUGIN_VERSION=""
ARG TARGETOS
ARG TARGETARCH
RUN PLUGIN_SPEC="github.com/caddy-dns/cloudflare"; \
    if [ -n "${CLOUDFLARE_PLUGIN_VERSION}" ]; then PLUGIN_SPEC="${PLUGIN_SPEC}@${CLOUDFLARE_PLUGIN_VERSION}"; fi; \
    GOOS=${TARGETOS} GOARCH=${TARGETARCH} xcaddy build "v${CADDY_VERSION}" --with "${PLUGIN_SPEC}"

FROM caddy:${CADDY_VERSION}-alpine
ARG APK_REFRESH_STAMP=""
RUN : "${APK_REFRESH_STAMP}" && apk upgrade --no-cache
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
