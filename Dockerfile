FROM amazoncorretto:17

COPY target/*.jar app.jar

RUN chmod +x /app.jar && chown 1000:1000 /app.jar

EXPOSE 8080

ENTRYPOINT ["java","-jar","/app.jar"]