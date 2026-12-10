# 发布手册

## 零、先说结论

**自己用不需要发布。** 插件已注册进你本机的 `workbuddy-plugins-local` 市场，现在就能用。

发布只为一件事：**让别人也能装上**。而"别人"在哪个平台，决定了该发什么、往哪发。

## 一、先分清：能跨平台的是 Skill，不是插件

| 产物 | 格式 | 谁能用 |
|---|---|---|
| **技能包**（6 个 SKILL.md 及其附件） | Agent Skills 开放标准，纯 Markdown + YAML | Claude、Codex、Cursor、Gemini CLI、Copilot、VS Code、OpenCode 等 70+ 平台 |
| **插件包**（`plugin.json` + `ai.workbuddy` 扩展） | Agent Plugins 标准 + WorkBuddy 私有扩展 | **只有 WorkBuddy** |

`extensions["ai.workbuddy"]` 是 WorkBuddy 私有字段，其他客户端不认。所以：

- 想给**所有平台**的人用 → 发布 `portable/skills/` 这个技能包
- 想给**WorkBuddy 用户**用 → 发布插件或单个技能到 WorkBuddy 开放平台

两者不冲突，可以都发。

## 二、三条发布路径

### 路径 A：GitHub 仓库（最通用，推荐先走这条）

零成本、无审核、所有平台通吃。

1. 在 GitHub 建一个公开仓库，比如 `software-launchpad-skills`
2. 把 `portable/` 下的 `skills/`、`install.sh`、`install.bat`、zip 提交上去
3. 写一份 README，说明「把 skills/ 复制到 `~/.agents/skills/` 或 `~/.claude/skills/` 即可」
4. 想在 Claude Skills Hub、agensi 等社区目录里被搜到，按各站规则提交仓库地址即可

优点：立刻可用，不受审核周期限制；缺点：用户需要会复制文件。

### 路径 B：WorkBuddy 开放平台

在 WorkBuddy 里：**插件页 → 我的 → 去上架**，会跳转到开放平台。可提交的类型有 Skill、专家、连接器、插件。

流程：

1. 登录并完成认证。**个人认证可以发布 Skill、专家、连接器**；Buddy 应用和硬件接入仅企业认证可用。
2. 选择资产类型。你这次要发的是 **Skill**（成本最低、最快过审）。一个 zip 提交一个技能，6 个技能分别提交。
3. 填写展示信息（中文名、简介、分类、图标）。平台有双语对齐要求，中英文都要填。
4. 提交审核。平台走三道：**安全扫描 → AI 审核 → 人工抽检**，官方口径约 7 个工作日。
5. 通过后发布，可选发布范围：面向公开用户的 WorkBuddy 市场，或面向企业客户的企业市场。

注意事项：

- **更新必须递增 `version`**，否则不会生效
- 打包用 `zip -X`。macOS 的 `ditto` 会带入 `__MACOSX` 元数据目录，平台解析器会拒收（本仓库的 `build.py` 已按干净路径打包，不用 `ditto`）
- YAML 里冒号后必须空一格，`version` 字段必填，否则报「缺少 Skill 版本号」（本仓库每个 `SKILL.md` 的 `metadata.version` 都已填好）
- 企业主体发布资产要选服务类目（1–5 个大类），部分类目要资质证明
- 入驻与发布目前免费。若开启定价（买断或订阅），平台有服务费，比例以内测期公告为准

单技能 zip 已帮你准备好：`portable/single/` 下每个技能一个 zip，直接上传。

### 路径 C：第三方技能市场

如 Claude Skills Hub、agensi 等社区目录。多数接受 GitHub 仓库地址或 zip，部分有安全扫描和人工审核。规则各异，按各站提交页走。这类市场是跨平台的，同一个包能同时出现在多个目录。

## 三、发布前检查清单

逐条确认，任何一条不过就别发：

- [ ] 包内没有 API Key、令牌、密码、个人隐私信息
- [ ] 没有调用任何平台专有工具（本套技能已确认：只用 shell 命令和文件读写）
- [ ] 每个 `SKILL.md` 的 `name` 与目录名一致，全小写连字符
- [ ] `description` 里写清了触发词和典型用户说法
- [ ] 正文里没有 `../` 这类跨技能相对路径（已改为按技能名引用）
- [ ] 每个 `SKILL.md` 正文在 500 行以内
- [ ] `plugin.json` 的 `version` 和每个 `SKILL.md` 的 `metadata.version` 都已递增
- [ ] YAML 冒号后有空格
- [ ] zip 由 `python build.py` 生成，路径是 `<技能名>/SKILL.md`（总包是 `skills/<技能名>/SKILL.md`），没有多余的系统元数据目录
- [ ] 涉及金融、医疗、未成年人等敏感领域时，加免责声明

## 四、关于定价

平台在建设期，上架不等于立刻收钱。真正决定收入的是被调用的次数，而被调用取决于 `description` 写得准不准——用户说一句话就能命中，才有人反复用。

如果只是给自己的项目和同学用，不必上架。GitHub 仓库 + 一句安装命令，成本最低。

## 五、来源与免责

以上开放平台流程整理自 2026 年公开的社区实测文章，**平台规则会变，以 WorkBuddy 开放平台当期页面显示为准**。上架前建议先在客户端里点一次「去上架」，看当前表单要求，再按实际字段准备。
