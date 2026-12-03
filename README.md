![GitHub Workflow Status](https://img.shields.io/github/actions/workflow/status/beevelop/docker-java/docker.yml?style=for-the-badge)
![Docker Pulls](https://img.shields.io/docker/pulls/beevelop/java.svg?style=for-the-badge)
![Docker Stars](https://img.shields.io/docker/stars/beevelop/java?style=for-the-badge)
![Docker Image Size (tag)](https://img.shields.io/docker/image-size/beevelop/java/latest?style=for-the-badge)
![License](https://img.shields.io/github/license/beevelop/docker-java?style=for-the-badge)
[![GitHub release](https://img.shields.io/github/release/beevelop/docker-java.svg?style=for-the-badge)](https://github.com/beevelop/docker-java/releases)
![GitHub Release Date](https://img.shields.io/github/release-date/beevelop/docker-java?style=for-the-badge)
![CalVer](https://img.shields.io/badge/CalVer-YYYY.MM.MICRO-22bfda.svg?style=for-the-badge)
[![Beevelop](https://img.shields.io/badge/-%20Made%20with%20%F0%9F%8D%AF%20by%20%F0%9F%90%9Dvelop-blue.svg?style=for-the-badge)](https://beevelop.com)

# beevelop/java

OpenJDK 17 headless JDK on the Ubuntu-based [beevelop/base image](https://github.com/beevelop/docker-base). It includes `java` and `javac` and sets `JAVA_HOME` on `linux/amd64`, `linux/arm64`, and `linux/arm/v7`.

Install Maven, Gradle, or Ant in the derived image or use your project's build wrapper. The JDK stays on Java 17 for compatibility with the [Android image](https://github.com/beevelop/docker-android).

## Use the image

```sh
docker pull beevelop/java:latest
docker run --rm beevelop/java:latest java -version
docker run --rm beevelop/java:latest javac -version
```

Use a [release tag](https://github.com/beevelop/docker-java/releases) or an image digest for repeatable builds. Default-branch builds and versioned releases update `latest`. Scheduled builds also publish `nightly`.

## Build and verify

```sh
docker build --check .
docker build -t beevelop/java:local .
docker run --rm beevelop/java:local sh -ec '"$JAVA_HOME/bin/javac" -version'
```

Dependabot tracks the published base digest. To test against a locally built parent with Docker's default builder, override the parent at build time.

```sh
docker build --build-arg BASE_IMAGE=beevelop/base:local -t beevelop/java:local .
```

The [Docker Image workflow](https://github.com/beevelop/docker-java/actions/workflows/docker.yml) smoke-tests the JDK before publishing, attaches an SBOM and provenance, and uploads a scan of the published digest.

[MIT license](LICENSE)
