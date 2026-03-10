# Claude Code Skills 集合

这个仓库包含了常用的 Claude Code Agent Skills，方便多台电脑同步使用。

## 已包含的 Skills

| Skill | 描述 |
|-------|------|
| `async-python-patterns` | Python 异步编程模式 |
| `deploy-to-vercel` | 部署应用到 Vercel |
| `find-skills` | 发现和安装新的 skills |
| `frontend-architecture` | 前端架构设计模式 |
| `frontend-design-pro` | 前端设计与 UI 生成 |
| `nextjs-app-router-patterns` | Next.js App Router 模式 |
| `nextjs-best-practices` | Next.js 最佳实践 |
| `react-best-practices` | React 最佳实践 |
| `react-performance-optimization` | React 性能优化 |
| `vercel-composition-patterns` | Vercel React 组合模式 |
| `vercel-react-best-practices` | Vercel React 最佳实践 |
| `vercel-react-native-skills` | React Native 最佳实践 |
| `web-design-guidelines` | Web 设计指南 |

## 快速安装

### 方法一：直接克隆安装（推荐）

```bash
# 克隆仓库
git clone https://github.com/hcnan1996/skills.git

# 进入目录并运行安装脚本
cd skills
./install.sh
```

### 方法二：手动安装

```bash
# 1. 克隆仓库到临时目录
git clone https://github.com/hcnan1996/skills.git /tmp/claude-skills

# 2. 创建目标目录
mkdir -p ~/.agents/skills
mkdir -p ~/.claude/skills

# 3. 复制所有 skills
for skill in /tmp/claude-skills/*/; do
    skill_name=$(basename "$skill")
    [[ "$skill_name" == ".git" ]] && continue
    [[ ! -f "$skill/SKILL.md" ]] && continue

    cp -R "$skill" ~/.agents/skills/
    ln -s "../../.agents/skills/$skill_name" ~/.claude/skills/
done

# 4. 清理
rm -rf /tmp/claude-skills
```

## 更新 Skills

当仓库有更新时，重新运行安装脚本即可：

```bash
cd skills
git pull
./install.sh
```

## 添加新的 Skill

如果你想添加新的 skill 到这个仓库：

1. 将 skill 文件夹复制到仓库目录
2. 更新上面的 skill 列表
3. 提交并推送：

```bash
git add .
git commit -m "添加新的 skill: xxx"
git push
```

## 目录结构

```
skills/
├── README.md           # 本文件
├── install.sh          # 一键安装脚本
├── async-python-patterns/
├── deploy-to-vercel/
├── find-skills/
├── frontend-architecture/
├── frontend-design-pro/
├── nextjs-app-router-patterns/
├── nextjs-best-practices/
├── react-best-practices/
├── react-performance-optimization/
├── vercel-composition-patterns/
├── vercel-react-best-practices/
├── vercel-react-native-skills/
└── web-design-guidelines/
```

## 注意事项

- 安装脚本会覆盖已存在的同名 skill
- Skills 实际存储在 `~/.agents/skills/`
- `~/.claude/skills/` 中的内容是符号链接
