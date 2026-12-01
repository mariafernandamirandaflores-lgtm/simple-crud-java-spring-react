# syntax=docker/dockerfile:1
FROM gradle:6.4.1-jdk8 AS build
WORKDIR /workspace
COPY simple-crud-api/ ./
RUN chmod +x gradlew && ./gradlew --no-daemon clean bootJar

FROM amazoncorretto:8-alpine-jre
WORKDIR /app
COPY --from=build /workspace/build/libs/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
