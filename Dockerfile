# Minimaler Devcontainer auf Ubuntu-Basis
FROM mcr.microsoft.com/devcontainers/base:ubuntu

# gh CLI installieren (offizielle GitHub CLI Repo)
RUN apt update && \
    apt install -y gh && \
    apt clean && rm -rf /var/lib/apt/lists/*
