ARG MINDUSTRY_VERSION=v154.3

FROM eclipse-temurin:17-jre AS builder

ARG MINDUSTRY_VERSION
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL -o /tmp/server-release.jar \
    https://github.com/Anuken/Mindustry/releases/download/${MINDUSTRY_VERSION}/server-release.jar

FROM eclipse-temurin:17-jre-alpine

RUN addgroup -g 1000 mindustry \
    && adduser -D -u 1000 -G mindustry mindustry

COPY --from=builder /tmp/server-release.jar /opt/server-release.jar

WORKDIR /data

RUN chown -R mindustry:mindustry /data /opt/server-release.jar

USER mindustry

EXPOSE 6567/tcp 6567/udp

ENTRYPOINT ["java", "-jar", "/opt/server-release.jar"]
