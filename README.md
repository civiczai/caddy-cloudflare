# caddy-cloudflare

Automated multi-architecture (`linux/amd64`, `linux/arm64`) Alpine builds of official [Caddy](https://github.com/caddyserver/caddy) bundled with [`github.com/caddy-dns/cloudflare`](https://github.com/caddy-dns/cloudflare).

## Usage

```bash
docker pull ghcr.io/civiczai/caddy-cloudflare:latest
```

Available tags:
- `:latest`
- `:2-alpine`
- `:<version>` (matches upstream Caddy release tags, e.g. `:2.11.9`)

## Automation

A scheduled GitHub Actions workflow checks daily for upstream changes across Caddy releases (`caddyserver/caddy`), Docker Hub image digests (`caddy:<version>-alpine` and `caddy:2-builder`), and `github.com/caddy-dns/cloudflare` plugin versions, plus triggers a weekly Alpine `apk upgrade` refresh. Build state is tracked on the multi-arch OCI index via `io.civiczai.upstream.fingerprint` annotations so unchanged runs are skipped cleanly.
