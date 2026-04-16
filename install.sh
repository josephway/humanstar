#!/usr/bin/env bash
# install.sh — 将 HumanStar 专家库安装到 Claude Code
# 用法: bash install.sh [--skills-dir ~/.claude/skills]
#
# 安装内容:
#   1. 45 位蒸馏专家 skill → ~/.claude/skills/
#   2. nuwa (skill 造人工具) → ~/.claude/skills/huashu-nuwa/
#   3. darwin (skill 优化工具) → ~/.claude/skills/darwin-skill/
#   4. 专家库目录 → ~/.claude/memory/expert_directory.md
#   5. 辅助脚本 → ~/.claude/skills/humanstar/scripts/

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="${1:-$HOME/.claude/skills}"
MEMORY_DIR="$HOME/.claude/memory"

echo "⭐ HumanStar — 蒸馏人类思维模型"
echo "   安装目标: $SKILLS_DIR"
echo ""

# ── 1. 安装专家 skill ──
echo "📦 安装 45 位蒸馏专家..."
installed=0
skipped=0
for skill_dir in "$SCRIPT_DIR/experts"/*/; do
  skill_name=$(basename "$skill_dir")
  target="$SKILLS_DIR/$skill_name"
  if [ -d "$target" ]; then
    echo "   ⏭  $skill_name (已存在，跳过)"
    ((skipped++))
  else
    cp -r "$skill_dir" "$target"
    echo "   ✅ $skill_name"
    ((installed++))
  fi
done
echo "   安装: $installed | 跳过: $skipped"

# ── 2. 安装 nuwa ──
echo ""
echo "📦 安装 nuwa (skill 造人工具)..."
if [ -d "$SKILLS_DIR/huashu-nuwa" ]; then
  echo "   ⏭  huashu-nuwa (已存在，跳过)"
else
  cp -r "$SCRIPT_DIR/tools/nuwa" "$SKILLS_DIR/huashu-nuwa"
  echo "   ✅ huashu-nuwa"
fi

# ── 3. 安装 darwin ──
echo ""
echo "📦 安装 darwin (skill 优化工具)..."
if [ -d "$SKILLS_DIR/darwin-skill" ]; then
  echo "   ⏭  darwin-skill (已存在，跳过)"
else
  cp -r "$SCRIPT_DIR/tools/darwin" "$SKILLS_DIR/darwin-skill"
  echo "   ✅ darwin-skill"
fi

# ── 4. 安装专家库目录 ──
echo ""
echo "📦 安装专家库目录..."
mkdir -p "$MEMORY_DIR"
if [ -f "$MEMORY_DIR/expert_directory.md" ]; then
  echo "   ⏭  expert_directory.md (已存在，跳过。如需更新请手动合并)"
else
  cp "$SCRIPT_DIR/registry/expert_directory.md" "$MEMORY_DIR/"
  echo "   ✅ expert_directory.md → $MEMORY_DIR/"
fi

# ── 5. 安装辅助脚本 ──
echo ""
echo "📦 安装辅助脚本..."
target_scripts="$SKILLS_DIR/humanstar/scripts"
mkdir -p "$target_scripts"
cp "$SCRIPT_DIR/scripts/"*.sh "$target_scripts/"
chmod +x "$target_scripts"/*.sh
echo "   ✅ init-skill.sh, verify-skill.sh"

# ── 完成 ──
echo ""
echo "⭐ HumanStar 安装完成!"
echo ""
echo "使用方式:"
echo "  在 Claude Code 中直接提问，专家 skill 会自动匹配激活"
echo "  触发词示例：「用塔勒布视角分析」「芒格怎么看」「帮我重新思考」"
echo ""
echo "工具:"
echo "  nuwa:   蒸馏新专家 → 「造 skill」或「蒸馏 XX」"
echo "  darwin:  优化现有 skill → 评估/打磨 skill 质量"
echo ""
echo "验证安装:"
echo "  bash $target_scripts/verify-skill.sh"
