#!/usr/bin/env bash
# ============================================================
#  KnowledgeVault Starter — 一键安装脚本
#  支持 macOS / Linux / Windows (Git Bash)
# ============================================================

set -euo pipefail

echo ""
echo "============================================"
echo "  KnowledgeVault Starter — 安装向导"
echo "============================================"
echo ""

# --- 1. 检测系统 ---
OS="unknown"
if [[ "$OSTYPE" == "darwin"* ]]; then OS="macos"; fi
if [[ "$OSTYPE" == "linux"* ]]; then OS="linux"; fi
if [[ "$OSTYPE" == "msys"* ]] || [[ "$OSTYPE" == "cygwin"* ]]; then OS="windows"; fi

echo "[1/7] 检测到系统: $OS"
if [[ "$OS" == "unknown" ]]; then
  echo "⚠️  无法识别系统类型，部分功能可能不可用"
fi

# --- 2. 读取配置 ---
CONFIG_FILE="$(cd "$(dirname "$0")" && pwd)/config.ini"

if [[ ! -f "$CONFIG_FILE" ]]; then
  echo ""
  echo "❌ 未找到 config.ini，请先复制 config.ini.example → config.ini 并填写"
  exit 1
fi

# 读取配置（兼容 macOS/Linux）
VAULT_PATH=$(grep "^VAULT_PATH=" "$CONFIG_FILE" | cut -d'=' -f2- | tr -d '"' | xargs)
GETNOTES_DIR=$(grep "^GETNOTES_DIR=" "$CONFIG_FILE" | cut -d'=' -f2- | tr -d '"' | xargs)
OBSIDIAN_PATH=$(grep "^OBSIDIAN_PATH=" "$CONFIG_FILE" | cut -d'=' -f2- | tr -d '"' | xargs)

echo "[2/7] 配置读取完成"
echo "  Vault 路径: $VAULT_PATH"
echo "  Get笔记目录: $GETNOTES_DIR"

# --- 3. 创建 Vault 目录结构 ---
echo ""
echo "[3/7] 创建 Vault 目录结构..."

mkdir -p "$VAULT_PATH/原始资料/文章"
mkdir -p "$VAULT_PATH/原始资料/播客"
mkdir -p "$VAULT_PATH/原始资料/报告"
mkdir -p "$VAULT_PATH/知识库/摘要"
mkdir -p "$VAULT_PATH/知识库/概念"
mkdir -p "$VAULT_PATH/知识库/索引"
mkdir -p "$VAULT_PATH/输出/问答"
mkdir -p "$VAULT_PATH/输出/健康检查"
mkdir -p "$VAULT_PATH/思考"
mkdir -p "$VAULT_PATH/模板"

echo "  ✓ 目录结构创建完成"

# --- 4. 复制模板文件 ---
echo ""
echo "[4/7] 复制模板文件..."

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/vault-template"

if [[ -d "$TEMPLATE_DIR" ]]; then
  # 复制模板（排除 .git）
  cp -r "$TEMPLATE_DIR/." "$VAULT_PATH/" 2>/dev/null || \
  python3 "$SCRIPT_DIR/scripts/copy-template.py" "$TEMPLATE_DIR" "$VAULT_PATH"
  echo "  ✓ 模板文件复制完成"
else
  echo "  ⚠️  未找到 vault-template/ 目录，跳过模板复制"
fi

# 替换模板中的占位符
echo "  替换路径占位符..."
if command -v python3 &>/dev/null; then
  python3 "$SCRIPT_DIR/scripts/replace-placeholder.py" "$VAULT_PATH" "$VAULT_PATH"
fi

echo "  ✓ 占位符替换完成"

# --- 5. Obsidian 插件配置提示 ---
echo ""
echo "[5/7] Obsidian 插件安装指引"
echo "  请在 Obsidian 中手动安装以下插件（设置 → 第三方插件 → 浏览）："
echo "    1. Templater"
echo "    2. Dataview"
echo "    3. QuickAdd"
echo "    4. Obsidian Git（可选，用于自动备份）"
echo "    5. Smart Connections（可选，用于语义搜索）"
echo "    6. MpClipper Sync（用于手机剪藏小红书/微信）"
echo ""
echo "  插件配置文件已预置在："
echo "    $VAULT_PATH/.obsidian/plugins/"
echo "  安装插件后，Obsidian 会自动读取配置。"

# --- 6. Get笔记同步配置（可选）---
echo ""
echo "[6/7] Get笔记同步配置（可选）"

if [[ -n "$GETNOTES_DIR" ]] && [[ "$GETNOTES_DIR" != "DISABLED" ]]; then
  echo "  检测到 Get笔记目录配置: $GETNOTES_DIR"
  echo "  请手动完成以下步骤："
  echo "    1. 安装 Python 3.8+"
  echo "    2. 安装依赖: pip install playwright pyyaml"
  echo "    3. 安装浏览器: python -m playwright install chromium"
  echo "    4. 运行一次: python sync.py（会弹出二维码，用 Get笔记 App 扫码）"
  echo "    5. 扫码成功后，token 会保存，之后可设置定时任务"
  echo ""
  echo "  macOS 用户可使用已提供的 plist 文件配置 launchd 定时任务"
else
  echo "  Get笔记同步已禁用（在 config.ini 中设置 GETNOTES_DIR 可启用）"
fi

# --- 7. WorkBuddy 自动化配置提示 ---
echo ""
echo "[7/7] WorkBuddy 自动化配置"
echo "  请在 WorkBuddy 中创建以下 4 个自动化任务："
echo ""
echo "  1. ima → Obsidian 同步"
echo "     时间: 每天 21:00"
echo "     提示词: 从 ima 拉取新内容，写入VAULT_PATH/原始资料/"
echo ""
echo "  2. 知识编译 /compile"
echo "     时间: 每天 22:30"
echo "     提示词: （见 automations/compile-prompt.md）"
echo ""
echo "  3. 健康检查 /lint"
echo "     时间: 每周日 20:00"
echo "     提示词: （见 automations/lint-prompt.md）"
echo ""
echo "  4. 每日知识摘要"
echo "     时间: 每天 08:00"
echo "     提示词: （见 automations/digest-prompt.md）"
echo ""

# --- 完成 ---
echo ""
echo "============================================"
echo "  ✅ 安装完成！"
echo "============================================"
echo ""
echo "  下一步："
echo "    1. 打开 Obsidian，选择「打开其他仓库」→「打开文件夹为仓库」"
echo "    2. 选择: $VAULT_PATH"
echo "    3. 安装上述插件（如未自动识别）"
echo "    4. 开始使用！"
echo ""
echo "  文档: $SCRIPT_DIR/docs/usage-guide.md"
echo ""
