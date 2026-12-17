# syntax=docker/dockerfile:1
# check=error=true
ARG BASE_IMAGE=beevelop-base

FROM beevelop/base:latest@sha256:aa9f61d9ef8387b00e95c8b663d2fcadfa35a02879a81a14bf9579687f7c1784 AS beevelop-base

FROM ${BASE_IMAGE} AS java
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends openjdk-17-jdk-headless \
    && ln -s "$(dirname "$(dirname "$(readlink -f "$(command -v javac)")")")" /opt/java \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/opt/java

HEALTHCHECK NONE
