#!/bin/bash
# ──────────────────────────────────────────────────────────────────────
#  OmniRoute Setup Script
#  一键下载配置文件和 docker-compose
# ──────────────────────────────────────────────────────────────────────

set -e

# Color output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# URLs
ENV_EXAMPLE_URL="https://raw.githubusercontent.com/diegosouzapw/OmniRoute/main/.env.example"
DOCKER_COMPOSE_URL="https://raw.githubusercontent.com/rogeecn/omniroute-build/main/docker-compose.prod.yml"

echo -e "${GREEN}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  OmniRoute 一键安装脚本${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════════${NC}"
echo ""

# Step 1: Download .env.example as .env
echo -e "${YELLOW}[1/2]${NC} 下载 .env 配置文件..."
if [ -f ".env" ]; then
    echo -e "${YELLOW}  ⚠️ 警告: .env 文件已存在，跳过下载${NC}"
    echo -e "     如需重新下载，请先删除现有的 .env 文件"
else
    if curl -s -o .env "$ENV_EXAMPLE_URL"; then
        echo -e "${GREEN}  ✓ .env 文件下载成功${NC}"
    else
        echo -e "${RED}  ✗ .env 文件下载失败${NC}"
        exit 1
    fi
fi
echo ""

# Step 2: Download docker-compose.prod.yml
echo -e "${YELLOW}[2/2]${NC} 下载 docker-compose.prod.yml..."
if curl -s -o docker-compose.prod.yml "$DOCKER_COMPOSE_URL"; then
    echo -e "${GREEN}  ✓ docker-compose.prod.yml 下载成功${NC}"
else
    echo -e "${RED}  ✗ docker-compose.prod.yml 下载失败${NC}"
    exit 1
fi
echo ""

echo -e "${GREEN}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  安装完成！${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${YELLOW}下一步操作:${NC}"
echo -e "  1. 编辑 .env 文件，配置你的密钥:"
echo -e "     ${GREEN}nano .env${NC}  或  ${GREEN}vim .env${NC}"
echo ""
echo -e "  2. 启动服务:"
echo -e "     ${GREEN}docker compose -f docker-compose.prod.yml up -d${NC}"
echo ""
echo -e "  3. 查看日志:"
echo -e "     ${GREEN}docker compose -f docker-compose.prod.yml logs -f${NC}"
echo ""
echo -e "  4. 停止服务:"
echo -e "     ${GREEN}docker compose -f docker-compose.prod.yml down${NC}"
echo ""
