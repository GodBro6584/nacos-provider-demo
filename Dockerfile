# ===== 第一阶段：编译打包 =====
FROM registry.cn-hangzhou.aliyuncs.com/acs/maven:3.8-openjdk-8 AS builder
WORKDIR /build
COPY . .
RUN mvn clean package -DskipTests

# ===== 第二阶段：运行（保留你原来的配置） =====
FROM registry.access.redhat.com/ubi8/openjdk-8:latest

USER root

RUN mkdir -p /home/cloudnative

WORKDIR /home/cloudnative

COPY --from=builder /build/target/nacos-provider-demo-1.0-SNAPSHOT.jar /home/cloudnative/nacos-provider-demo-1.0-SNAPSHOT.jar

ENTRYPOINT ["java","-jar","nacos-provider-demo-1.0-SNAPSHOT.jar"]
