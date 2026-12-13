# Caddy with the Cloudflare DNS provider (DNS-01 for Let's Encrypt), built by
# .github/workflows/build.yml and pushed to ghcr.io/2stacks/caddy-cloudflare
# (tags <caddy version> and <caddy version>-cf<plugin version>).
#
# Base images pinned tag@sha256 and the plugin by version. Renovate updates
# all three in one PR; merging rebuilds, pushes and signs the image.
# The workflow reads both versions from the lines below: keep their shape.
FROM caddy:2.11.9-builder@sha256:409a9e515de42fb07fda78ac23b0c37f75d6a039858c399cad3de5c1c97eeeeb AS builder
RUN xcaddy build --with github.com/caddy-dns/cloudflare@v0.2.4

FROM caddy:2.11.9@sha256:ba5419d52b77fc3e52d78418342ed27f009d9d36dbae790d12a5dfbbde1b4ab7
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
