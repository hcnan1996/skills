#!/bin/bash
# Claude Code Skills 安装脚本
# 使用方法: ./install.sh

set -e

SKILLS_DIR="$HOME/.agents/skills"
CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🚀 安装 Claude Code Skills..."

# 创建目录
mkdir -p "$SKILLS_DIR"
mkdir -p "$CLAUDE_SKILLS_DIR"

# 复制所有 skills
for skill_dir in "$REPO_DIR"/*/; do
    skill_name=$(basename "$skill_dir")

    # 跳过非 skill 目录
    if [[ "$skill_name" == ".git" ]] || [[ "$skill_name" == "scripts" ]]; then
        continue
    fi

    # 检查是否是 skill 目录（包含 SKILL.md）
    if [[ ! -f "$skill_dir/SKILL.md" ]]; then
        continue
    fi

    echo "📦 安装 skill: $skill_name"

    # 删除已存在的 skill
    if [[ -d "$SKILLS_DIR/$skill_name" ]]; then
        rm -rf "$SKILLS_DIR/$skill_name"
    fi
    if [[ -L "$CLAUDE_SKILLS_DIR/$skill_name" ]]; then
        rm -f "$CLAUDE_SKILLS_DIR/$skill_name"
    fi

    # 复制 skill 到 ~/.agents/skills/
    cp -R "$skill_dir" "$SKILLS_DIR/"

    # 创建符号链接到 ~/.claude/skills/
    ln -s "../../.agents/skills/$skill_name" "$CLAUDE_SKILLS_DIR/$skill_name"
done

echo "✅ Skills 安装完成！"
echo ""
echo "已安装的技能:"
ls -1 "$SKILLS_DIR"
