#!/bin/bash

echo "Validating Devops Service..."

# 检查 Java 版本
echo "Checking Java version..."
java -version
if [ $? -ne 0 ]; then
    echo "ERROR: Java is not installed or not in PATH"
    exit 1
fi

# 检查端口 8080 是否被占用
echo "Checking port 8080..."
if lsof -Pi :8080 -sTCP:LISTEN -t >/dev/null 2>&1 ; then
    echo "WARNING: Port 8080 is already in use"
fi

# 检查构建产物是否存在
echo "Checking build artifacts..."
if [ ! -f "devops-service/build/libs/devops-service-1.0.0.jar" ]; then
    echo "ERROR: JAR file not found, please run: ./gradlew :devops-service:bootJar"
    exit 1
fi

# 检查 Docker 是否安装（如果需要部署）
echo "Checking Docker installation..."
if command -v docker &> /dev/null; then
    echo "Docker is installed: $(docker --version)"
else
    echo "WARNING: Docker is not installed, deployment will be skipped"
fi

# 检查 kubectl 是否安装（如果需要部署到 K8s）
echo "Checking kubectl installation..."
if command -v kubectl &> /dev/null; then
    echo "kubectl is installed: $(kubectl version --client)"
else
    echo "WARNING: kubectl is not installed, Kubernetes deployment will be skipped"
fi

echo "Validation completed successfully!"
exit 0