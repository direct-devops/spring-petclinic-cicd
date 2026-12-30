FROM eclipse-temurin:17-jdk-alpine

COPY target/*.jar app.jar

RUN chmod +x /app.jar && chown 1000:1000 /app.jar

EXPOSE 8080

ENTRYPOINT ["java","-jar","/app.jar"]