# syntax=docker/dockerfile:1
# check=error=true
ARG BASE_IMAGE=beevelop-base

FROM beevelop/base:latest@sha256:8870ea9ad8196cdf4cb058bae1d3e4cf6e95262ddd583eb1159988c9a3c597dd AS beevelop-base

FROM ${BASE_IMAGE} AS java
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends openjdk-17-jdk-headless \
    && ln -s "$(dirname "$(dirname "$(readlink -f "$(command -v javac)")")")" /opt/java \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/opt/java

HEALTHCHECK NONE
