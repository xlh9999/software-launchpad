# 使用手册

## 一、这套东西现在是一个源 + 派生产物

| 位置 | 是什么 | 怎么用 |
|---|---|---|
| `D:\MySkill-develop\plugin\software-launchpad\` | **唯一的源**，你改这里 | 改完跑 `build.bat` |
| `C:\Users\xiong\.workbuddy\plugins\marketplaces\workbuddy-plugins-local\software-launchpad\` | **WorkBuddy 插件**，已注册。平台规定插件只能放这里 | 新开会话，直接说「我想做个东西」 |
| `D:\MySkill-develop\portable\` | **跨平台技能包**（6 个技能 + 安装脚本 + zip），由源自动生成 | 给 Codex、Qoder 等客户端用 |
| `D:\MySkill-develop\_archive\` | 历史版本，留着备查，**不要改** | 不用管 |

**只改第一处。** `portable/skills` 和所有 zip 都是 `build.bat` 从源复制出来的，直接改它们下次构建就被覆盖。

## 二、在 WorkBuddy 里怎么用

插件已注册，**新开一个会话**才会加载。

三种发起方式，效果一样：

1. **直接说想法**（推荐）
   > 我想做一个能记录每天吃了什么的小工具，但我不会编程。

   入口技能会自己判断该从哪一步开始。

2. **说「继续」**
   已经有进度了，它会探测你现在到哪一步，只带你走下一步。

3. **显式点名**
   > /launchpad-router
   > 用 app-idea-to-plan 帮我规划

## 三、在 Codex 和 Qoder 里怎么用（已为你装好）

你这台机器上的三个客户端，技能目录各有约定。**三处都已经装好了**，重启客户端即可生效：

| 客户端 | 技能目录 | 状态 |
|---|---|---|
| WorkBuddy | 插件机制，不走技能目录 | 已注册为插件 |
| Codex CLI | `~/.codex/skills/`（也读 `~/.agents/skills/`） | 已安装 |
| Qoder（Qoder CN CLI / 桌面版） | `~/.qoder-cn/skills/` | 已安装（该目录原有 18 个其他技能） |
| Qoder（CN IDE / 通义灵码） | `~/.lingma/skills/` | 已安装 |
| Qoder 国际版 CLI | `~/.qoder/skills/` | 已安装 |

**文件已经在正确位置了，不需要再跑脚本。** 唯一还要做的动作是**重启客户端**——技能在启动时扫描目录，不重启读不到。

以后改了技能内容，双击 `build.bat`（或 `portable\install.bat`）同步。

### Qoder 目录说明（容易搞错的地方）

Qoder 有多个变体，目录不一样：

| 变体 | 用户级目录 | 项目级目录 |
|---|---|---|
| Qoder CN CLI | `~/.qoder-cn/skills/` | `.qoder/skills/` |
| Qoder CN IDE（原通义灵码） | `~/.lingma/skills/` | `.lingma/skills/` |
| Qoder 国际版 | `~/.qoder/skills/` | `.qoder/skills/` |

你这台机器上有 `.qoder-cn`（里面已经有 18 个其他技能），说明用的是 **Qoder CN CLI**，所以装在 `~/.qoder-cn/skills/`。如果你平时是在 Qoder 的图形界面里用、读不到，告诉我，我再装一份到 `~/.lingma/skills/`。

### 其他平台备用对照

以后换了客户端，按这张表手动放：

| 平台 | 个人目录 |
|---|---|
| Claude Code | `~/.claude/skills/` |
| Codex CLI | `~/.codex/skills/`、`~/.agents/skills/` |
| Qoder CN CLI | `~/.qoder-cn/skills/` |
| Qoder CN IDE | `~/.lingma/skills/` |
| Qoder 国际版 | `~/.qoder/skills/` |
| Cursor | `~/.cursor/skills/`、`~/.agents/skills/` |
| Gemini CLI | `~/.gemini/skills/`、`~/.agents/skills/` |
| GitHub Copilot / VS Code | `~/.copilot/skills/`、`~/.agents/skills/` |
| ChatGPT | 云端产品，不走本地目录，以官方为准 |

**只想给某个项目用**（不进全局）：把 `skills/` 复制到项目根目录的 `.agents/skills/` 或 `.qoder/skills/`，团队成员拉代码就都拿到了。

**完全不想安装**、临时试一次：让 Agent 直接读文件即可：

> 读 D:\MySkill-develop\plugin\software-launchpad\skills\launchpad-router\SKILL.md，按它执行。

## 四、典型对话长什么样

```
你：我想做一个记录每天吃了什么的小工具，但我不会编程。

Agent：先用一句话告诉我：你想做一个什么东西，给谁用？

你：就是记一下每天吃了什么，我自己用。

Agent：这个东西主要在哪里打开？
       A. 网页 —— 浏览器输入网址就能用
          类比：像路边的公告板……
          代价：不能装到手机桌面，得记住网址
       B. 微信小程序 ……
       C. 手机 App ……
       ★ 推荐 A：不用审核、不花钱，最快看到成品。
       不确定？直接回「按你推荐的来」。

你：按你推荐的来。

Agent：这个东西是只有你自己用，还是别人也要用？
……
```

全程你只需要回答「是什么」和「选哪个」，不需要懂任何技术。最终会得到一个 `PROJECT_PLAN.md`，然后依次配环境、搭骨架、做功能、发布。

**什么时候可以只说「按你推荐的来」**：任何时候。它会用默认推荐继续，并在方案里记下这是推荐值。

## 五、改了之后怎么同步

1. 改 `D:\MySkill-develop\plugin\software-launchpad\skills\` 里的文件
2. **提升版本号**，两处都要改：
   - `plugin\software-launchpad\.codebuddy-plugin\plugin.json` 的 `version`（WorkBuddy 靠它识别更新）
   - 每个 `SKILL.md` 的 `metadata.version`（上架时平台要校验）
3. 双击 `build.bat`：同步 `portable/skills`、重打 6 个单技能 zip 和 1 个总包
4. 需要同步到 WorkBuddy 插件目录时：`python build.py --sync-plugin`（或双击 `sync-plugin.bat`，它就是这个命令的快捷方式）
5. 需要同步到其他客户端时：双击 `portable\install.bat`

第 3 步之前不要手动改 `portable/`，第 4、5 步是往你的客户端目录写文件，确认要更新再跑。

## 六、常见问题

**说「我想做个东西」没反应？**
先看是哪个平台。WorkBuddy 里要新开会话；其他平台要先跑安装脚本并重启。

**触发到了但流程不对，直接开始写代码了？**
说明加载的是别的技能。显式点名 `/launchpad-router` 试一次。

**它会真的在我电脑上装软件吗？**
只有 `dev-environment-setup` 会，而且必须先问你、得到同意才动手。`app-idea-to-plan` 只写一份方案文件，不执行任何命令。

**它会丢掉我改的东西吗？**
默认不会。回退优先用 `git stash`（可恢复），要彻底丢弃改动时会先列出将丢失的内容并等你同意。

**文件夹里已经有我的项目，它会覆盖吗？**
不会。入口技能发现目录里已有代码会先停下来问你这是谁的项目，再决定接管、退出、还是反推一份方案。

**能离线用吗？**
规划和部分开发可以。搭骨架、部署需要联网。

**跨平台有差异吗？**
正文里没有调用任何平台的专有工具，所以行为一致。差别只在命令：Windows 用 `winget`，macOS 用 `brew`；`ipconfig` 对应 `ifconfig`。技能正文里两种都写了。

**Skills 和这个插件的关系？**
Skill 是跨平台标准格式，能拿到任何支持 Agent Skills 的客户端用。插件是 WorkBuddy 特有的打包单位，只有 WorkBuddy 能装。所以跨平台靠 Skills，不靠插件。
