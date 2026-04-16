# OmniRoute Docker 镜像 - 开箱即用

这是 OmniRoute 的预构建 Docker 镜像，基于 GitHub Actions 自动构建。

## 🚀 快速开始

### 方式一：一键安装（推荐）

使用我们提供的一键安装脚本，自动下载所有配置文件：

```bash
# 下载并运行安装脚本
curl -fsSL https://raw.githubusercontent.com/rogeecn/omniroute-build/main/setup.sh | bash

# 或使用 wget
wget -qO- https://raw.githubusercontent.com/rogeecn/omniroute-build/main/setup.sh | bash
```

脚本会自动完成以下操作：

- 下载 `.env` 配置文件模板
- 下载 `docker-compose.yml` 配置文件

安装完成后，按照提示编辑 `.env` 文件并启动服务。

### 方式二：手动安装

#### 1. 克隆配置文件

```bash
git clone https://github.com/rogeecn/OmniRoute.git
cd OmniRoute
```

#### 2. 下载 docker-compose 配置

```bash
# 下载开箱即用的 docker-compose.prod.yml
wget https://raw.githubusercontent.com/rogeecn/omniroute-build/main/docker-compose.prod.yml -O docker-compose.yml
```

或从 [omniroute-build](https://github.com/rogeecn/omniroute-build) 仓库复制。

#### 3. 配置环境变量

```bash
# 下载环境变量模板
wget https://raw.githubusercontent.com/diegosouzapw/OmniRoute/main/.env.example -O .env

# 编辑配置文件
nano .env
```

### 启动服务

```bash
# 启动 OmniRoute
docker compose up -d

# 查看日志
docker compose logs -f

# 停止服务
docker compose down
```

### 访问服务

- **Dashboard**: http://localhost:20128

## 📦 镜像信息

- **镜像**: `ghcr.io/rogeecn/omniroute:latest`

## 📚 相关链接

- [OmniRoute 原仓库](https://github.com/diegosouzapw/OmniRoute)
- [镜像构建仓库](https://github.com/rogeecn/omniroute-build)
- [详细文档](https://github.com/rogeecn/omniroute-build/blob/main/README_GHCR.md)
