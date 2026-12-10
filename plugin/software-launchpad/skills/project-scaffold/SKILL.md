---
name: project-scaffold
description: "当环境已配好、但项目文件夹里还没有可运行的代码时使用。按 PROJECT_PLAN.md 确定的技术栈创建项目骨架，做到「能启动、能打开页面」即停，不写业务功能。触发说法：「搭个架子」「把项目建起来」「下一步」「没有 package.json」。"
compatibility: 需要执行 shell 与 npm 命令，需要访问网络下载依赖；不依赖任何平台专有工具。
license: MIT
metadata:
  version: "1.1"
  author: xiao-xiong
  category: scaffold
---

# 搭项目骨架

目标只有一个：**让项目能启动、能看到一个页面**。看到页面就停，不要在同一个阶段开始写功能。

前提：环境已就绪（`node -v` 能返回版本、git 身份已配好）。没配好先回 `dev-environment-setup`。

全程约 5 分钟，主要花在下载依赖上。开工前先说这个预期。

**命令先说人话再执行**：每条命令执行前用一句话说清"做什么、为什么"，执行完说结果。不要连着跑一串。

## 第一步：确认放哪

`PROJECT_PLAN.md` 所在的文件夹就是项目根目录，代码直接放这里，不要再套一层。

如果这个文件夹里已经有 `package.json`，说明骨架已存在，直接回 `launchpad-router`，不要重复创建。

## 第二步：按方案选命令

### 网页（Next.js，方案里的默认推荐）

```
npx create-next-app@latest . --ts --tailwind --eslint --app --no-src-dir --import-alias "@/*"
```

- 中途若问 `Would you like to use Turbopack?`，选默认（回车）即可，两种都能跑。
- 若提示目录非空，是因为这里已有 `PROJECT_PLAN.md`，属正常，选择继续创建。
- 不要手工建文件模拟项目结构。脚手架生成的配置（编译、路由、样式）靠手写几乎不可能一次对。

### 网页（Vite + React，方案选了轻量前端时）

```
npm create vite@latest . -- --template react-ts
npm install
```

### Python 小工具 / 数据处理（Streamlit）

```
pip install streamlit
```

然后建一个 `app.py`，先只放能显示一行字的代码，跑通再写功能。

### 微信小程序

不能用命令行创建，需要微信开发者工具。引导用户：

1. 到微信公众平台注册小程序账号，拿到 AppID（个人主体即可）
2. 安装微信开发者工具
3. 新建项目，目录选项目根文件夹，填入 AppID

**这一步必须用户自己完成**（涉及账号注册与实名），你只给指引，不代为操作。

### 手机 App（React Native + Expo）

```
npx create-expo-app@latest .
```

启动与验证和网页不同：跑起来后终端会打印一个二维码，用户在手机上装 **Expo Go**（应用商店搜得到）扫码，就能在自己手机上看到页面。

这条路比网页重得多（要装手机 App、要扫码、调试链路更长）。**用户在这条路上卡住时，优先建议退回网页版**：网页也能"添加到主屏幕"，外观接近 App，零成本。

### 电脑桌面工具（Electron）

```
npm init electron-app@latest .
```

若提示目录非空或要求给目录名，先在同级的空临时目录里创建，再把生成的文件搬进项目根目录（`PROJECT_PLAN.md` 保留在根目录）。

这条路的第一版如果只是"自己用的工具"，**建议先做网页版**：浏览器全屏后体验接近桌面软件，不用打包、不用担心杀毒误报。只有必须读写本地文件时才值得上 Electron。

## 第三步：启动，并且看到东西

```
npm run dev
```

- Next.js 默认 `http://localhost:3000`
- Vite 默认 `http://localhost:5173`
- Expo 是扫码，不是网址
- Electron 是 `npm start`，会直接弹出桌面窗口
- **以终端打印的实际地址为准**，不要照抄文档里的端口
- 让用户亲手打开这个地址
- **看到页面 = 骨架完成。** 空白页也算成功，说明工具链是通的

启动失败时按下面处理，不要重复执行创建命令（会生成第二个项目）：

| 报错 | 原因 | 处理 |
|---|---|---|
| `EADDRINUSE` | 端口被占，上一个窗口没关 | 关掉旧进程，或用 `npm run dev -- -p 3001` |
| `Cannot find module` | 依赖没装全 | `npm install` 后重试 |
| `'npm' 不是内部或外部命令` | 环境没配好 | 回 `dev-environment-setup` |
| `npm install` 一直转圈 | 网络到官方源不通 | 回 `dev-environment-setup` 换国内镜像 |
| 页面一直转圈 | 编译未完成或崩溃 | 看终端输出，把报错原文贴出来 |
| 中文乱码 | 终端编码 | 切 UTF-8（`chcp 65001`） |
| `Please tell me who you are`（存档时） | 没配 git 身份 | 回 `dev-environment-setup` 第五步 |

## 第四步：立刻存第一个档

骨架刚跑通、还没改任何东西，这是最干净的存档点。

存档前先看一眼要存什么：

```
git status
```

把看到的东西用一句话告诉用户（"有 12 个文件要存档，都是脚手架生成的"），确认没有奇怪的东西（`.env`、密钥文件、用户的私人文件）再继续。**`git add -A` 会把当前目录下所有改动都存进去**，包括不该存的文件，所以这一步不能跳。

```
git init
git add -A
git commit -m "项目骨架"
```

- `.gitignore` 由脚手架自动生成，不要删。它会排除 `node_modules`，没有它仓库会变成几万个文件。
- 提交信息用中文写清这一步做了什么，不要写 `update`、`init`。

## 第五步：把实际版本回写方案

脚手架装出来的版本可能比方案里写的新（例如方案写 Next.js 15，实际装的是 16）。**以实际为准**，把 `PROJECT_PLAN.md`「技术栈」表里的版本号改成实际版本。不用问用户，这是记录事实。

## 第六步：交回入口

> 骨架跑通了，能看到页面。下一步：开始做第一个功能。

回到 `launchpad-router`。**不要在这里顺手加功能**——骨架和功能分两阶段，出问题时才能判断是哪一层坏的。
