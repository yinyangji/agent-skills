# Agent Skills · 通用开发技能库

用于 Codex CLI、Cursor 中的 Codex 扩展以及支持 Agent Skills 规范的开发工具。集中维护经过提炼的自定义工作流及经过来源核验的第三方技能，避免在每个项目重复编写相同的提示词。重点是轻量化、跨项目复用和可验证的工程质量。

## 技能目录

| 技能 | 用途 | 适用场景 |
| --- | --- | --- |
| [efficient-dev-workflow](skills/efficient-dev-workflow/SKILL.md) | HarnessMinusMinus 思想的轻量化开发工作流：复用已有决策、聚合确定性检查、控制上下文和按需分析失败 | 跨项目的多步骤开发、调试、构建和回归测试 |
| [cangjie-skill（仓颉）](skills/cangjie-skill/SKILL.md) | 把长文档、课程、书籍及经验沉淀为有来源、可验证的能力卡和 Skill | 专业知识蒸馏、架构规范、故障排查手册与领域 Skill 建设 |

该技能不替换 Codex Harness，不安装额外模型或服务，也不保证固定的 Token 节省比例。

## 快速安装（Linux）

在实际运行 Codex 的计算机上执行：

```bash
git clone https://github.com/yinyangji/agent-skills.git
cd agent-skills
bash install.sh
```

安装器将本仓库的技能复制到当前用户的 `~/.agents/skills/`。不需要 root 权限，不修改 Codex 配置，不覆盖已安装的技能。

按需安装或查看清单：

```bash
bash install.sh --list
bash install.sh efficient-dev-workflow
bash install.sh cangjie-skill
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

## 仓颉 Skill：知识蒸馏

- 上游：[kangarooking/cangjie-skill](https://github.com/kangarooking/cangjie-skill)，MIT 许可。
- 收录版本：2.5.0（2026-09-13 补包），来源提交 [3adf9e6](https://github.com/kangarooking/cangjie-skill/commit/3adf9e61eec96edf34055432942f2952cfd7cfd9)。
- 完整保留 [LICENSE](skills/cangjie-skill/LICENSE)、[BUILD_INFO.json](skills/cangjie-skill/BUILD_INFO.json) 及官方发布包内全部配套文件。已核验发布包 SHA256 和清单中 62 个文件的哈希。
- 确定性编译工具依赖 Python 3.10+、PyYAML；部分校验可使用 jsonschema，Token 统计可使用 tiktoken。安装脚本仅复制文件，不自动安装依赖或执行上游工具。

调用示例（先准备有使用权限的原始文档）：

```text
$cangjie-skill 将我提供的技术规范和已验证的故障排查记录
蒸馏为一个可复用的工程 Skill。标明每条规则的出处、适用版本、
验证方式和未确认项；先输出草稿，不修改系统配置或部署服务。
```

复杂蒸馏任务按需读取方法、提取器与模板；并行不可用时采用串行提取。不要为常规小修复启动整套知识蒸馏流水线，不把未验证的建议作为已确认规则，且不要将内部资料、密钥或原始日志提交到公开仓库。第三方工具在审查后于隔离的工作目录执行，不授予自动部署或写入权限。

### 与高效开发工作流如何配合

| 场景 | 仓颉 | efficient-dev-workflow |
| --- | --- | --- |
| 阅读专业手册、规范 | 将可追溯的规则和操作方法沉淀为能力卡 | 按需查阅，不重复加载原始资料 |
| 开发与调试 | 将已确认的测试、故障定位方法形成可验证规范 | 复用现有检查脚本、运行必要回归 |
| 机密计算／MaaS | 整理 CVM 生命周期、实体板卡识别、VFIO 绑定与占用区别、容器交付及加密边界等专业知识 | 执行项目已有的开发、测试和只读诊断流程 |

仓颉属于知识生产工具，不是推理服务组件，不会直接提升模型推理性能、虚拟机性能或 Token 利用率。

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
