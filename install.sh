#!/bin/bash
# ============================================================
# 🏥 AI 8维减肥系统 - 一键安装脚本
# 仓库: https://github.com/halaoluan/hermes-weight-loss-system
# 协议: MIT
# ============================================================

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  🏥 AI 8维减肥系统 一键安装${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# ── 检测 AI 工具 ──────────────────────────────────────────
TOOL=""
SKILL_DIR=""

if command -v hermes &>/dev/null; then
    TOOL="Hermes Agent"
    SKILL_DIR="$HOME/.hermes/skills/health"
elif command -v claude &>/dev/null; then
    TOOL="Claude Code"
    SKILL_DIR="$HOME/.claude/skills"
elif [ -d "$HOME/.codebuddy/skills" ]; then
    TOOL="CodeBuddy"
    SKILL_DIR="$HOME/.codebuddy/skills"
else
    echo -e "${YELLOW}⚠️ 未检测到 AI 工具目录，将安装到当前目录。${NC}"
    SKILL_DIR="./hermes-weight-loss-system"
fi

echo -e "${GREEN}🔍 检测到: ${TOOL:-"未检测到特定AI工具"}${NC}"
echo -e "${GREEN}📂 安装位置: $SKILL_DIR${NC}"
echo ""

# ── 创建目录 ──────────────────────────────────────────────
mkdir -p "$SKILL_DIR"

# ── 下载技能 ──────────────────────────────────────────────
echo -e "${BLUE}📥 正在下载 AI 8维减肥系统...${NC}"

if command -v git &>/dev/null; then
    # Git 方式
    TARGET="$SKILL_DIR/hermes-weight-loss-system"
    if [ -d "$TARGET" ]; then
        echo -e "${YELLOW}📂 目录已存在，更新中...${NC}"
        cd "$TARGET" && git pull 2>/dev/null
    else
        git clone --depth=1 https://github.com/halaoluan/hermes-weight-loss-system.git "$TARGET"
    fi
    echo -e "${GREEN}✅ 下载完成！${NC}"
else
    # 无 Git 时使用 curl 下载 ZIP
    ZIP_URL="https://github.com/halaoluan/hermes-weight-loss-system/archive/refs/heads/main.zip"
    if command -v curl &>/dev/null; then
        curl -L -o /tmp/hermes-weight-loss.zip "$ZIP_URL"
    elif command -v wget &>/dev/null; then
        wget -O /tmp/hermes-weight-loss.zip "$ZIP_URL"
    else
        echo -e "${YELLOW}❌ 需要安装 git 或 curl${NC}"
        exit 1
    fi
    
    # 解压
    if command -v unzip &>/dev/null; then
        unzip -o /tmp/hermes-weight-loss.zip -d "$SKILL_DIR"
        mv "$SKILL_DIR/hermes-weight-loss-system-main" "$SKILL_DIR/hermes-weight-loss-system" 2>/dev/null || true
        rm -f /tmp/hermes-weight-loss.zip
    else
        echo -e "${YELLOW}❌ 需要安装 unzip${NC}"
        exit 1
    fi
    echo -e "${GREEN}✅ 下载完成！${NC}"
fi

echo ""

# ── 安装完成提示 ──────────────────────────────────────────
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  ✅ 安装成功！${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

if [ "$TOOL" = "Hermes Agent" ]; then
    echo -e "📌 使用方法："
    echo ""
    echo -e "  在 Hermes 对话中发送："
    echo -e "  ${GREEN}  /skill hermes-weight-loss-system${NC}"
    echo ""
    echo -e "  或者加载 ai-weight-loss 技能："
    echo -e "  ${GREEN}  /skill ai-weight-loss${NC}"
    echo ""
    echo -e "  然后输入你的个人信息开始使用👇"
    echo -e "  ${YELLOW}  我的信息：35岁/男/175cm/85kg/高血脂/服阿托伐他汀20mg${NC}"
    echo ""
elif [ "$TOOL" = "Claude Code" ]; then
    echo -e "📌 使用方法："
    echo ""
    echo -e "  在 Claude Code 中加载技能："
    echo -e "  ${GREEN}  /skill hermes-weight-loss-system${NC}"
    echo ""
    echo -e "  或者直接在对话中引用 ai-weight-loss 技能内容"
    echo ""
else
    echo -e "📌 安装位置："
    echo -e "  ${GREEN}  $SKILL_DIR/hermes-weight-loss-system/${NC}"
    echo ""
    echo -e "  将 ai-weight-loss/SKILL.md 加载到你的 AI 工具中即可使用"
    echo ""
fi

echo -e "📂 技能包含："
echo -e "  ├── 🏥 ① 健康评估（新增！用药/病史评估）"
echo -e "  ├── 🥗 ② 个人营养计划"
echo -e "  ├── 💪 ③ 无器材居家锻炼"
echo -e "  ├── ⏰ ④ 间歇性断食指南"
echo -e "  ├── 🛒 ⑤ 经济购物清单"
echo -e "  ├── 🔥 ⑥ 日常动力教练"
echo -e "  ├── 💧 ⑦ 水和睡眠优化"
echo -e "  └── 🌱 ⑧ 生活方式减脂"
echo ""
echo -e "${YELLOW}⭐ 核心理念：健康 > 断食 > 营养 > 运动 > 一切${NC}"
echo -e "${YELLOW}⭐ 开源免费 · MIT协议 · GitHub: halaoluan/hermes-weight-loss-system${NC}"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
