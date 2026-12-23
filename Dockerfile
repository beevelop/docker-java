# syntax=docker/dockerfile:1
# check=error=true
ARG BASE_IMAGE=beevelop-base

FROM beevelop/base:latest@sha256:de370bb67b09f78ac9fe6f98de2c57f13c8a3c8c2fa289a23378fa259d076f60 AS beevelop-base

FROM ${BASE_IMAGE} AS java
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends openjdk-17-jdk-headless \
    && ln -s "$(dirname "$(dirname "$(readlink -f "$(command -v javac)")")")" /opt/java \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/opt/java

HEALTHCHECK NONE
