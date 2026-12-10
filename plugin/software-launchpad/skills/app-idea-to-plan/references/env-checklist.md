# 环境清单与检测

由 `dev-environment-setup` 主导使用。`app-idea-to-plan` 只用它来写「环境需求」一节，**不做检测**。

## 一、检测命令（先跑这个，不要凭猜）

**Windows（PowerShell 或 Git Bash 通用）**

```
node -v
npm -v
git --version
python --version
code -v
git config --global user.name
git config --global user.email
```

若提示"不是内部或外部命令"，说明该项未安装或 PATH 未生效，记为缺口。

最后两条返回空 → git 身份没配过，后面第一次存档会失败，要先配（见第五节）。

**macOS / Linux**

```
node -v && npm -v && git --version && python3 --version && code -v
```

**定位实际安装位置**（用于判断是否装了两份、或旧版本抢占）

```
where node        # Windows
which node        # macOS / Linux
```

## 二、最小环境需求

| 组件 | 版本要求 | 用途（对用户的说法） | 是否必需 |
|---|---|---|---|
| Node.js | 20 LTS 或以上，须偶数版 | 跑开发工具、把代码变成能打开的页面 | 必需（网页/小程序/App） |
| npm | 随 Node.js 附带 | 下载别人写好的现成代码 | 必需，随 Node 装 |
| Git | 任意近三年版本 | 存档和回退，改坏了能退回去 | 必需 |
| git 身份 | 配一次即可 | 存档时记录是谁存的，没配会直接报错 | 必需 |
| 代码编辑器 | VS Code 最新 | 写代码的地方 | 必需 |
| 浏览器 | Chrome 或 Edge 最新 | 看自己做出来的效果 | 必需 |
| Python | 3.11 或以上 | 仅在选了 Python 方案时需要 | 按方案 |
| 数据库客户端 | — | 托管后端用网页后台即可，**不需要装** | 通常不需要 |

**不要装**：Docker、Nginx、MySQL 本地服务端、Java JDK（除非方案明确要求）。

## 三、安装目录规范（必须校验）

用户指定目录时，逐项检查：

- 只允许：英文字母、数字、下划线 `_`、连字符 `-`
- 禁止：中文、空格、括号、`&`、`+`、`#`、emoji
- 不要用默认的 `C:\Program Files`（写入需管理员权限，且后续插件常装不进去）
- 不要放在桌面或下载文件夹（路径长且易被误删）

推荐形态：`D:\dev\nodejs`、`D:\dev\git`、`D:\dev\vscode`

**用户指定了含中文或空格的路径时**，必须说明原因并建议更换，不要照着装。原因：这类路径会让大量工具链报错，且报错信息通常指向别处，排查成本极高——这是零基础用户最容易卡死的一类问题。

**安装前确认**是否需要管理员权限，提前告知，避免执行到一半弹出权限窗口。

## 四、国内网络环境

国内网络下官方源经常连不上。**先判断，不要等卡住了才处理。**

**npm 换国内镜像**（Node.js 装完就做，一次性）

```
npm config set registry https://registry.npmmirror.com
```

**pip 换国内镜像**（只在方案选了 Python 时需要）

```
pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple
```

两条命令都改用户级配置，属于"改系统设置"，执行前要说明并征得同意。

**winget 不可用或失败时**（老版本 Windows 没有 winget，或网络导致失败）：改用官网安装包，由用户自己点完成。你要告诉他三件事：去哪个站点、选哪个版本、装到哪里。

| 软件 | 官网 | 选哪个 |
|---|---|---|
| Node.js | nodejs.org | **LTS 且为偶数版**（20.x、22.x），不要选 Current 奇数版 |
| Git | git-scm.com | 默认安装项一路下一步 |
| VS Code | code.visualstudio.com | System Installer，**务必勾选「添加到 PATH」** |
| Python | python.org | 具体次版本（3.11、3.12），**勾选「Add python.exe to PATH」** |

「添加到 PATH」这两个勾最容易漏，漏了后面就会报"不是内部或外部命令"。

**海外托管服务**（Vercel、Netlify、GitHub Pages、Cloudflare Pages）在国内访问不稳定，部署选型见 `ship-and-share`。

## 五、git 身份配置（一次性）

```
git config --global user.name "用户想用的名字"
git config --global user.email "用户的邮箱"
```

不配的话，第一次 `git commit` 会报 `Please tell me who you are`，这段报错对零基础用户是天书。邮箱不会联网验证，只是记在存档记录里；用户不愿给真实邮箱时，用任意形如 `名字@example.com` 的写法即可。

## 六、常见故障对照

| 现象 | 原因 | 处理 |
|---|---|---|
| `node` 不是内部或外部命令 | 装完没重开终端，PATH 未刷新 | 关闭终端重开；仍不行则检查环境变量 |
| `code -v` 报"不是内部或外部命令"，但 VS Code 明明装了 | 安装时没勾「添加到 PATH」 | 重装并勾选，或手动把 VS Code 的 bin 目录加进 PATH |
| 命令能跑但版本是旧的 | 机器上有两份，旧的 PATH 更靠前 | 用 `where node` 定位，卸载旧的或调整顺序 |
| `npm install` 一直卡住或超时 | 网络到官方源不通 | 换国内镜像源（见第四节） |
| `winget` 提示找不到命令 | 系统版本较旧，没有 winget | 改用官网安装包（见第四节） |
| `EPERM` / `EACCES` 权限错误 | 装在了受保护目录 | 换到用户目录，或用管理员权限 |
| 各种莫名其妙报错，路径看着正常 | 路径含中文或空格 | 换到全英文无空格路径重装 |
| `python` 提示去 Microsoft Store 安装 | 只有商店别名，没装本体 | 装官方版，并在设置里关闭应用执行别名 |
| 启动时报端口被占用 | 上一个进程没关干净 | 回到跑着服务的那个窗口按 **Ctrl+C**；找不到窗口就在任务管理器里结束 `node.exe`；或改用其他端口 |
| 中文显示成乱码 | 终端编码 | 切到 UTF-8（`chcp 65001`） |
| 装完杀毒软件报警或文件消失 | 误报拦截 | 加入白名单后重装 |
| `git commit` 报 `Please tell me who you are` | 没配 git 身份 | 执行第五节的两条命令 |

## 七、交接时的问法

对每个缺口，一次只问一项，不要合并：

> 你的电脑上还没有 Node.js，开发要用到它，用来把代码变成能打开的页面。
> 要现在装吗？装到哪个目录？

拿到「装」和目录之后，写成明确的执行项：

```
待安装
- Node.js 20 LTS → D:\dev\nodejs  （装完用 node -v 验证）
- Git            → D:\dev\git     （装完用 git --version 验证）
```

每项都带验证命令，装一项验一项，不要全部装完再统一测。
