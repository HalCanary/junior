ARG GO_VERSION=1.25.4
ARG TARGETOS="linux"
ARG TARGETARCH="amd64"

## Note that the `--platform` argument must be `$TARGETOS/$TARGETARCH`.

FROM debian:bookworm-slim as workstation
ARG TARGETOS
ARG TARGETARCH
ARG GO_VERSION
RUN apt-get update && apt-get install -y \
    git curl gcc g++ make nodejs npm \
    && rm -rf /var/lib/apt/lists/*
RUN echo https://go.dev/dl/go${GO_VERSION}.${TARGETOS}-${TARGETARCH}.tar.gz && \
    curl -L https://go.dev/dl/go${GO_VERSION}.${TARGETOS}-${TARGETARCH}.tar.gz | \
    tar -C /usr/local -xz
ENV PATH=$PATH:/usr/local/go/bin

FROM workstation as claude-junior
RUN npm install -g @anthropic-ai/claude-code
RUN useradd --create-home --shell /bin/bash junior
USER junior
WORKDIR /home/junior/workspace
RUN git config --global user.email "claude-junior@example.com" \
 && git config --global user.name "Claude Junior [$(claude --version)]"
ENTRYPOINT ["claude"]
CMD ["--dangerously-skip-permissions", "--verbose", "-p"]

