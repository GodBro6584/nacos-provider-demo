FROM registry.cn-hangzhou.aliyuncs.com/acs/maven:3.8-openjdk-8

WORKDIR /build
COPY pom.xml .
COPY src ./src

RUN mkdir -p /root/.m2 && \
    echo '<settings><mirrors><mirror><id>aliyun</id><mirrorOf>central</mirrorOf><url>https://maven.aliyun.com/repository/central</url></mirror></mirrors></settings>' > /root/.m2/settings.xml

RUN mvn clean package -DskipTests -B

WORKDIR /app
RUN cp /build/target/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
