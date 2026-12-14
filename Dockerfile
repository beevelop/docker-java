# syntax=docker/dockerfile:1
# check=error=true
ARG BASE_IMAGE=beevelop-base

FROM beevelop/base:latest@sha256:3fc962d3e86aad71f47166c999c1656367477e46af304263beed5f50759b1533 AS beevelop-base

FROM ${BASE_IMAGE} AS java
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends openjdk-17-jdk-headless \
    && ln -s "$(dirname "$(dirname "$(readlink -f "$(command -v javac)")")")" /opt/java \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/opt/java

HEALTHCHECK NONE
