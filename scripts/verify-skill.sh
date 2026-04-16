#!/usr/bin/env bash
# verify-skill.sh — 验证蒸馏 skill 的完整性
# 用法: ./scripts/verify-skill.sh [skill-name]
# 不带参数时验证所有蒸馏 skill（*-perspective）
# 带参数时验证指定 skill

set -euo pipefail

SKILLS_DIR="$HOME/.claude/skills"
PASSED=0
FAILED=0
WARNINGS=0

check_skill() {
  local skill="$1"
  local dir="$SKILLS_DIR/$skill"
  local status="✅"
  local issues=""

  # 1. 目录存在
  if [[ ! -d "$dir" ]]; then
    echo "❌ $skill: 目录不存在"
    ((FAILED++))
    return
  fi

  # 2. git init
  if [[ ! -d "$dir/.git" ]]; then
    status="❌"
    issues+="[no git] "
  fi

  # 3. SKILL.md
  if [[ ! -f "$dir/SKILL.md" ]]; then
    status="❌"
    issues+="[no SKILL.md] "
  else
    local lines
    lines=$(wc -l < "$dir/SKILL.md")
    if [[ $lines -lt 200 ]]; then
      status="⚠️"
      issues+="[SKILL.md too short: ${lines} lines] "
    fi
    # 检查 frontmatter
    if ! head -1 "$dir/SKILL.md" | grep -q "^---"; then
      status="⚠️"
      issues+="[missing frontmatter] "
    fi
  fi

  # 4. references/research.md
  if [[ ! -f "$dir/references/research.md" ]]; then
    status="⚠️"
    issues+="[no research.md] "
  fi

  # 5. examples/demo-conversation.md
  if [[ ! -f "$dir/examples/demo-conversation.md" ]]; then
    status="⚠️"
    issues+="[no demo-conversation.md] "
  fi

  # 6. test-prompts.json
  if [[ ! -f "$dir/test-prompts.json" ]]; then
    status="⚠️"
    issues+="[no test-prompts.json] "
  fi

  # 7. LICENSE
  if [[ ! -f "$dir/LICENSE" ]]; then
    status="⚠️"
    issues+="[no LICENSE] "
  fi

  # 8. git 有 commit
  if [[ -d "$dir/.git" ]]; then
    local commits
    commits=$(cd "$dir" && git rev-list --count HEAD 2>/dev/null || echo 0)
    if [[ $commits -eq 0 ]]; then
      status="⚠️"
      issues+="[git no commits] "
    fi
  fi

  # 输出
  if [[ -z "$issues" ]]; then
    echo "$status $skill"
    ((PASSED++))
  elif [[ "$status" == "❌" ]]; then
    echo "$status $skill: $issues"
    ((FAILED++))
  else
    echo "$status $skill: $issues"
    ((WARNINGS++))
  fi
}

echo "🔍 验证蒸馏 skill 完整性"
echo "   目录: $SKILLS_DIR"
echo ""

if [[ -n "${1:-}" ]]; then
  check_skill "$1"
else
  for skill_dir in "$SKILLS_DIR"/*-perspective; do
    [[ -d "$skill_dir" ]] || continue
    skill_name=$(basename "$skill_dir")
    check_skill "$skill_name"
  done
fi

echo ""
echo "📊 结果: ✅ $PASSED 通过 | ⚠️  $WARNINGS 警告 | ❌ $FAILED 失败"
