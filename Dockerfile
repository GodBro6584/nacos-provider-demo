FROM registry.access.redhat.com/ubi8/openjdk-8:latest

WORKDIR /build

# 安装 curl、gzip、tar（使用 microdnf）
RUN microdnf install -y curl gzip tar && microdnf clean all

# 复制 pom.xml 和源码
COPY pom.xml .
COPY src ./src

# 下载并安装 Maven
RUN curl -o /tmp/maven.tar.gz https://mirrors.tuna.tsinghua.edu.cn/apache/maven/maven-3/3.8.8/binaries/apache-maven-3.8.8-bin.tar.gz && \
    tar -xzf /tmp/maven.tar.gz -C /opt && \
    export PATH=/opt/apache-maven-3.8.8/bin:$PATH && \
    mvn clean package -DskipTests -B

# 复制到运行目录
RUN mkdir -p /app && \
    cp target/nacos-provider-demo-1.0-SNAPSHOT.jar /app/app.jar

WORKDIR /app
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
