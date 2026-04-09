#!/bin/bash

echo "Starting Devops Service..."

# 检查是否已经编译
if [ ! -f "devops-service/build/libs/devops-service-1.0.0.jar" ]; then
    echo "Building project first..."
    ./gradlew :devops-service:bootJar
fi

# 启动服务
java -jar devops-service/build/libs/devops-service-1.0.0.jar