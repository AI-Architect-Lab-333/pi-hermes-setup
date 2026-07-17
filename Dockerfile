FROM node:22-bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g @earendil-works/pi-coding-agent

WORKDIR /workspace

VOLUME ["/root/.ssh", "/workspace"]

CMD ["pi"]
