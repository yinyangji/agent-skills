# Agent Skills · 通用开发技能库

用于 Codex CLI、Cursor 中的 Codex 扩展以及支持 Agent Skills 规范的开发工具。集中维护经过提炼的自定义工作流，避免在每个项目重复编写相同的提示词。重点是轻量化、跨项目复用和可验证的工程质量。

## 技能目录

| 技能 | 用途 | 适用场景 |
| --- | --- | --- |
| [efficient-dev-workflow](skills/efficient-dev-workflow/SKILL.md) | HarnessMinusMinus 思想的轻量化开发工作流：复用已有决策、聚合确定性检查、控制上下文和按需分析失败 | 跨项目的多步骤开发、调试、构建和回归测试 |

该技能不替换 Codex Harness，不安装额外模型或服务，也不保证固定的 Token 节省比例。

## 快速安装（Linux）

在实际运行 Codex 的计算机上执行：

```bash
git clone https://github.com/yinyangji/agent-skills.git
cd agent-skills
bash install.sh
```

安装器将本仓库的自定义技能复制到当前用户的 `~/.agents/skills/`。不需要 root 权限，不修改 Codex 配置，不覆盖已安装的技能。

按需安装或查看清单：

```bash
bash install.sh --list
bash install.sh efficient-dev-workflow
```

也可直接在 Codex 中使用内置安装技能：
```text
$skill-installer 从 https://github.com/yinyangji/agent-skills 安装 skills/efficient-dev-workflow。
```

如果通过 Cursor Remote SSH 使用 Codex，应安装在 Codex 实际运行的远程账户下；如果 Codex 在本机运行，应安装在本机账户下。其他机器需要分别安装。

## 在 Cursor / Codex 中使用

1. 打开任意代码项目，启动 Codex 对话。
2. 输入 `$` 或使用 `/skills` 查看可以调用的技能；若新技能未出现，重启 Codex 会话或扩展。
3. 明确调用示例：

```text
$efficient-dev-workflow 修复当前项目中的故障，并完成必要的回归测试。
```

也可以直接描述任务，由 Codex 按技能描述选择适用的技能。这个技能适合多步骤工程工作，不要求每个简单问题都加载它。

## 全局技能与项目规范

- 用户级：`~/.agents/skills/`，适用于当前用户的不同项目。
- 项目级：项目根目录的 `.agents/skills/`，适用于该项目。
- `AGENTS.md`：维护项目自身的构建、测试命令、技术栈约束与操作边界。
- 本仓库使用 `skills/` 存放可发布的技能源文件，由安装器复制到用户级目录。无需把整个仓库复制到每个开发项目。

通用技能不应硬编码某一项目的路径、设备、端口或私有凭据。生产操作、系统配置变更和 Git 推送仍需遵守原有授权。

## 更新与卸载

先同步技能仓库：

```bash
git pull --ff-only
bash install.sh --list
```

新技能可直接运行 `bash install.sh` 添加。为避免覆盖本机个性化修改，已有技能默认跳过。对于已存在的技能，先比较改动：

```bash
diff -ru ~/.agents/skills/efficient-dev-workflow skills/efficient-dev-workflow
```

确认后可以备份原目录到技能扫描目录之外，再重新安装：

```bash
backup="$(mktemp -d "$HOME/agent-skills-backup.XXXXXX")"
mv ~/.agents/skills/efficient-dev-workflow "$backup/"
bash install.sh efficient-dev-workflow
```

如需停止使用此技能，可将其目录移至技能扫描范围之外，或者通过 Codex 的技能配置禁用它。

## 推荐搭配的内置技能

这些技能由 Codex 或其插件提供，不在本仓库复制维护。是否可用以当前 Codex 客户端为准。

| 技能 | 推荐用途 |
| --- | --- |
| `skill-creator` | 将经过验证的流程提炼为可复用 Skill |
| `skill-installer` | 安装官方或其他 Git 仓库中的可复用技能 |
| `openai-docs` | 查询 OpenAI/Codex 官方文档 |
| `imagegen` | 生成或编辑图片素材 |

## 如何添加新的技能

在 `skills/<技能名>/` 中创建 `SKILL.md`，包含 `name`、`description` 和精简的任务说明；确有需要时再加上脚本或参考资料。目录名与技能名保持一致。

提交前检查是否包含凭据、私有环境信息、项目专用配置或无权分发的第三方资源；更新本 README 的技能索引。可以使用 Codex 内置的 `$skill-creator` 创建和校验技能。

## 参考资料

- [Codex Skills 官方使用说明](https://learn.chatgpt.com/docs/build-skills)
- [Agent Skills 开放规范](https://agentskills.io/)
- [HarnessMinusMinus](https://github.com/microsoft/HarnessMinusMinus)
