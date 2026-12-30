FROM registry.access.redhat.com/ubi8/openjdk-8:latest

WORKDIR /app
COPY target/nacos-provider-demo-1.0-SNAPSHOT.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
