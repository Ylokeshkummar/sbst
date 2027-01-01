FROM eclipse-temurin:21-jre-jammy

WORKDIR /app

RUN mkdir -p /app/logs /app/data \
    && chown -R 10001:10001 /app

COPY --chown=10001:10001 app.jar application.properties ./

USER 10001:10001

EXPOSE 8081

ENTRYPOINT ["java", "-XX:MaxRAMPercentage=50", "-jar", "/app/app.jar"]
