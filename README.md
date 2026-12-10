# 软件启动台 · Software Launchpad

给零基础用户的开发陪跑技能包：从一句想法，走到一个能发给别人的链接。

面向不会编程的人、非科班学生。它不教你写代码，而是把「做网页还是 App」「要不要服务器」「装什么软件」「改坏了怎么退回去」这些会让人卡住两天的决定，拆成一条固定的路：每次只问一个问题，给选项、给类比、给推荐，并且永远留一个「不确定，按你推荐的来」的出口。

## 包含的 6 个技能

| 技能 | 负责 | 用户会怎么说 |
|---|---|---|
| `launchpad-router` | 判断你现在走到哪一步，只带下一步 | 「继续」「下一步做什么」「我卡住了」 |
| `app-idea-to-plan` | 定形态、定架构、定技术栈，产出方案文件 | 「我想做个东西」「不知道用什么技术」 |
| `dev-environment-setup` | 检测本机、逐项确认后安装、装完验证 | 「命令找不到」「要装什么」 |
| `project-scaffold` | 按方案创建能启动的项目骨架 | 「搭个架子」「建起来」 |
| `dev-iterate` | 一次一件事的功能实现、验证、存档、报错排查 | 「加个功能」「报错了」「改坏了」 |
| `ship-and-share` | 本机预览 → 局域网 → 公网链接 → 域名/上架 | 「怎么发给别人」「上线」 |

完整路径：`想法 → 方案(PROJECT_PLAN.md) → 环境 → 骨架 → 逐个功能 → 发布链接`

## 怎么装

技能是 Agent Skills 开放标准格式（纯 Markdown + YAML），任何支持该标准的客户端都能用：Claude Code、Codex、Cursor、Gemini CLI、Copilot、VS Code、Qoder 等。

**方式一：跑安装脚本**

```bash
bash portable/install.sh                 # macOS / Linux
portable\install.bat                     # Windows
```

默认装到 `~/.agents/skills`、`~/.codex/skills`、`~/.qoder-cn/skills`（存在 `~/.lingma`、`~/.qoder` 时一并装入）。也可以只装到指定目录：`bash portable/install.sh /自定义/目录`。装完重启客户端。

**方式二：手动复制**

把 `portable/skills/` 下的 6 个目录复制到客户端的技能目录即可，例如 `~/.claude/skills/`。

**方式三：单个技能**

`portable/single/` 下每个技能一个 zip，需要哪个装哪个。

装好后直接说「我想做一个记录每天吃了什么的小工具，但我不会编程」就会自动触发；也可以显式调用 `/launchpad-router`。

## 目录结构

```
plugin/software-launchpad/     唯一的源，改这里
├── .codebuddy-plugin/plugin.json
├── ai.workbuddy/assets/icon.svg
└── skills/                    6 个技能，每个含 SKILL.md 与引用资料
portable/                      由 build.py 从源生成的跨平台包
├── skills/                    技能副本（可直接复制安装）
├── single/                    6 个单技能 zip
├── software-launchpad-skills.zip
├── install.sh / install.bat
build.py / build.bat           一键同步 portable 并重新打包
sync-plugin.bat                同步到 WorkBuddy 插件目录
USAGE.md                       使用手册
PUBLISH.md                     发布手册
```

## 改了之后怎么同步

1. 改 `plugin/software-launchpad/skills/` 里的文件
2. 递增版本号：`plugin/software-launchpad/.codebuddy-plugin/plugin.json` 的 `version`，以及每个 `SKILL.md` 的 `metadata.version`
3. 运行 `build.bat`（或 `python build.py`）重新生成 `portable/`

`portable/` 是派生产物，直接改它会被下次构建覆盖。

## 设计原则

- **一次只推进一个阶段**。环境没配好就搭骨架，一定失败，且失败信息很难看懂。
- **先解释，再询问，经确认才动手**。安装、删除、覆盖文件都要求明确同意。
- **命令先说人话再执行**。每条命令前说清做什么、为什么。
- **不做技术原理科普**。用类比说明差异，用户只需要选，不需要懂。
- **改坏了先收起来，不直接丢**。默认 `git stash`（可恢复），彻底丢弃必须先列出改动并征得同意。
- **不毁掉已有项目**。文件夹里已有代码时先问清楚是谁的，再决定接管还是退出。

## 版本

当前 **1.1.0**，变更记录见 [plugin/software-launchpad/README.md](plugin/software-launchpad/README.md)。

## 许可

MIT
