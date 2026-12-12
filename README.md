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

A scheduled GitHub Actions workflow checks daily for new upstream `caddyserver/caddy` releases, verifies that `caddy:<version>-alpine` is available on Docker Hub, and builds/pushes updated multi-arch images to GHCR only when a new version is missing.
