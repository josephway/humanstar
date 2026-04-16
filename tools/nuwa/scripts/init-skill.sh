#!/usr/bin/env bash
# init-skill.sh — nuwa Phase 4: 创建 skill 目录结构 + git init + 模板文件
# 用法: ./scripts/init-skill.sh <skill-name> [--author <name>]
# 示例: ./scripts/init-skill.sh goldsmith-perspective --author joe
#
# 保证：无论主 agent 还是子 agent 调用，都不会漏掉 git init

set -euo pipefail

# ── 参数解析 ──
SKILL_NAME="${1:?用法: init-skill.sh <skill-name> [--author <name>]}"
AUTHOR="joe"
if [[ "${2:-}" == "--author" && -n "${3:-}" ]]; then
  AUTHOR="$3"
fi

SKILL_DIR="$HOME/.claude/skills/$SKILL_NAME"

# ── 防重复 ──
if [[ -d "$SKILL_DIR" ]]; then
  echo "⚠️  目录已存在: $SKILL_DIR"
  if [[ -d "$SKILL_DIR/.git" ]]; then
    echo "✅ git 已初始化，跳过"
    exit 0
  fi
  echo "🔧 补充 git init..."
  cd "$SKILL_DIR"
  git init
  git add -A
  git commit -m "init: distill $SKILL_NAME skill"
  echo "✅ 补充完成"
  exit 0
fi

# ── 创建目录结构 ──
mkdir -p "$SKILL_DIR"/{references,examples}
echo "📁 目录已创建: $SKILL_DIR"

# ── git init ──
cd "$SKILL_DIR"
git init
echo "🔧 git init 完成"

# ── 模板文件 ──

# LICENSE
cat > LICENSE << 'EOF'
MIT License

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software.
EOF

# README.md
cat > README.md << EOF
# $SKILL_NAME

Expert perspective skill for Claude Code.

## Usage

Activate the skill in Claude Code, then ask questions in Chinese or English.

## Structure

\`\`\`
$SKILL_NAME/
├── SKILL.md              # Core skill definition
├── references/
│   └── research.md       # Research notes
├── examples/
│   └── demo-conversation.md  # Example conversations
├── test-prompts.json     # Darwin evaluation prompts
├── README.md
└── LICENSE
\`\`\`

## Version History

See \`git log\` for the complete evolution history.
EOF

# test-prompts.json (placeholder)
cat > test-prompts.json << 'EOF'
[]
EOF

echo "📄 模板文件已创建"

# ── 初始 commit ──
git add -A
git commit -m "init: scaffold $SKILL_NAME skill (author: $AUTHOR)"

# ── 验证 ──
echo ""
echo "✅ Skill 初始化完成:"
echo "   目录: $SKILL_DIR"
echo "   Git:  $(git rev-parse --short HEAD)"
echo "   文件: $(find . -not -path './.git/*' -type f | wc -l | tr -d ' ') 个"
echo ""
echo "下一步: 写入 SKILL.md + references/research.md + examples/demo-conversation.md + test-prompts.json"
