# ===== 第一阶段：用 Maven 构建 jar =====
FROM registry.cn-hangzhou.aliyuncs.com/acs/maven:3.8-openjdk-8 AS builder

WORKDIR /build
COPY pom.xml .
RUN mvn dependency:go-offline -B

COPY src ./src
RUN mvn clean package -DskipTests -B

# ===== 第二阶段：运行 =====
FROM registry.access.redhat.com/ubi8/openjdk-8:latest

WORKDIR /app
COPY --from=builder /build/target/nacos-provider-demo-1.0-SNAPSHOT.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
