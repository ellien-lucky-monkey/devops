# Devops Project

极简版本的 Spring Boot 多模块项目。

## 项目结构
- `devops-core`: 核心模块
- `devops-service`: 服务模块

## 前置要求
- JDK 11 或以上版本
- Gradle 7.2 (已包含 wrapper，无需单独安装)

## 构建运行

```bash
# 构建
./gradlew build

# 运行
./gradlew :devops-service:bootRun

# 清理
./gradlew clean
```

## API 端点
- `GET /` - 检查服务状态
- `GET /hello` - 测试核心模块功能