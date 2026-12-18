FROM ghcr.io/code0-tech/build-images/mise:711.1

# renovate: datasource=github-releases depName=FiloSottile/age extractVersion=^v(?<version>.+)$
ARG AGE_VERSION=1.4.0

# renovate: datasource=github-releases depName=rclone/rclone extractVersion=^v(?<version>.+)$
ARG RCLONE_VERSION=1.76.1

# renovate: datasource=github-releases depName=equinix-labs/otel-cli extractVersion=^v(?<version>.+)$
ARG OTEL_CLI_VERSION=0.4.5

RUN mise use -g age@$AGE_VERSION rclone@$RCLONE_VERSION github:equinix-labs/otel-cli@$OTEL_CLI_VERSION

RUN apt-get update && apt-get install -y --no-install-recommends zstd && rm -rf /var/lib/apt/lists/*
