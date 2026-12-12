FROM ghcr.io/code0-tech/build-images/mise:680.1

# renovate: datasource=github-releases depName=FiloSottile/age extractVersion=^v(?<version>.+)$
ARG AGE_VERSION=1.4.0

# renovate: datasource=github-releases depName=rclone/rclone extractVersion=^v(?<version>.+)$
ARG RCLONE_VERSION=1.76.1

RUN mise use -g age@$AGE_VERSION rclone@$RCLONE_VERSION
