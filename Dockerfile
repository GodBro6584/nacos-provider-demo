FROM registry.access.redhat.com/ubi8/ubi:latest

# 安装 JDK8 + Maven + curl（全部通过 microdnf）
RUN microdnf install -y java-1.8.0-openjdk-devel maven && microdnf clean all

WORKDIR /build
COPY pom.xml .
COPY src ./src

# 配置阿里云 Maven 镜像源，加速依赖下载
RUN mkdir -p /root/.m2 && \
    echo '<settings><mirrors><mirror><id>aliyun</id><mirrorOf>central</mirrorOf><url>https://maven.aliyun.com/repository/central</url></mirror></mirrors></settings>' > /root/.m2/settings.xml

RUN mvn clean package -DskipTests -B

WORKDIR /app
COPY --from=0 /build/target/nacos-provider-demo-1.0-SNAPSHOT.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
