# syntax=docker/dockerfile:1

# Pick Node version (default: 20)
ARG VARIANT="20"
FROM node:${VARIANT}-bullseye

# Install useful dev tools
RUN apt-get update \
    && apt-get -y install --no-install-recommends \
    curl git sqlite3 entr source-highlight tree \
    && rm -rf /var/lib/apt/lists/*

# CAP SDK version (default: latest)
ARG CAPVER="latest"
RUN npm install -g @sap/cds-dk@$CAPVER

# Set working directory inside the container
WORKDIR /workspace

# Create a new user "localcontainer" with home dir and bash shell and switch to it
RUN useradd -ms /bin/bash localcontainer
USER localcontainer