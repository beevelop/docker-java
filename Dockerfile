# syntax=docker/dockerfile:1
# check=error=true
ARG BASE_IMAGE=beevelop-base

FROM beevelop/base:latest@sha256:1b5f7081cbd019925b129fd5beb0c3379cdd2ebf9ee11ba8737701031fdc6a0c AS beevelop-base

FROM ${BASE_IMAGE} AS java
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends openjdk-17-jdk-headless \
    && ln -s "$(dirname "$(dirname "$(readlink -f "$(command -v javac)")")")" /opt/java \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/opt/java

HEALTHCHECK NONE
