---
name: cf-pages-preview
description: 当用户完成前端 demo、HTML 原型、活动页、静态站点、小程序 H5 模拟稿、React/Vite/Next 静态导出项目，并希望“发给同事看”“生成预览链接”“部署到 Cloudflare Pages”“推到 CF Pages”“创建在线预览”时，必须使用此 skill。负责识别可发布目录、检查 Cloudflare 账号/登录/网络可达性、做本地构建和安全预检、使用 Wrangler 发布到 Cloudflare Pages；如果用户没有账号或网络受限，则给出可执行的注册、登录、替代托管或离线交付方案。
---

# CF Pages Preview

把本地前端产物发布到 Cloudflare Pages，生成可分享给同事、上司或外部评审人员的预览链接。

## 适用场景

- 用户说“发给同事看”“给上司预览”“生成预览页面”“部署到 CF Pages / Cloudflare Pages”。
- 当前产物是单个 HTML、静态目录、活动页、前端 demo、H5 页面、小程序 WebView 模拟稿，或可构建的前端项目。
- 用户已经完成页面开发，需要一个别人能直接打开的公网链接。

## 工作原则

- 先验证，再部署。不要把空白页、构建失败、资源缺失或明显错位的页面发出去。
- 只上传最终可发布目录，例如 `dist`、`build`、`out`、`public` 或明确的静态目录。
- 不要上传 `.env`、API Key、Cookie、Token、日志、数据库、用户隐私数据、`node_modules`、设计源文件或本地缓存。
- 优先复用项目已有命令；没有现成部署命令时，再用 `wrangler pages deploy`。
- 如果认证、账号权限、项目名或构建条件缺失，明确说明阻塞点和下一步，不要假装部署成功。
- 不要默认用户已有 Cloudflare 账号。先检查 `wrangler whoami`，失败时把“注册/登录 Cloudflare”作为前置步骤。
- 不要断言 Cloudflare 在中国大陆“一定可访问”或“一定需要翻墙”。先诊断网络；如果用户侧遇到访问失败、登录页打不开、验证码卡住、部署超时、`.pages.dev` 无法打开，提示可能是地区、运营商、企业网络、DNS 或 Cloudflare 风控导致，并给出合规网络或替代托管方案。

## 执行流程

### 1. 识别项目类型

在用户指定目录或当前工作目录检查：

- 单 HTML：找到主要 `.html` 文件，确认相对资源存在。
- 静态目录：确认入口文件和资源目录，例如 `index.html`、`assets/`。
- Vite / React / Vue：读取 `package.json`，优先使用项目的 `build` 脚本，常见输出目录是 `dist`。
- Next.js：优先确认是否支持静态导出；常见输出目录是 `out`。如果项目依赖服务端能力，先说明 Cloudflare Pages 静态部署可能不适用。
- 已有部署脚本：如果 `package.json` 里有 `deploy`、`deploy:cf`、`pages:deploy` 等脚本，先阅读命令含义，再决定是否复用。

### 2. 本地预检

如果 skill 包内存在脚本，可以运行：

```bash
bash cf-pages-preview/scripts/cf-pages-preflight.sh <project-dir>
```

脚本会检查常见敏感字段、入口文件、`package.json` 脚本和候选发布目录。脚本结果是辅助判断，不能替代人工确认。

必要时补充检查：

```bash
rg -n "API_KEY|SECRET|TOKEN|Bearer|cookie|sk-|\\.env|PRIVATE_KEY" <publish-dir-or-project>
```

命中疑似敏感信息时暂停，向用户说明具体文件和风险，让用户决定是否脱敏或排除。

### 3. Cloudflare 账号和网络检查

Cloudflare Pages 部署需要 Cloudflare 账号和登录态。优先检查：

```bash
npx wrangler --version
npx wrangler whoami
```

如果 `whoami` 失败：

- 提示用户需要注册或登录 Cloudflare 账号。Cloudflare 有 Free plan，普通静态 demo 通常可从免费计划开始。
- 引导用户运行 `npx wrangler login`，它会打开浏览器授权。
- 如果浏览器授权页面打不开、验证码失败、连接超时或 CLI 无法回调，提示用户换用公司允许的合规网络、让已有 Cloudflare 权限的同事执行部署，或改用其他可访问的预览平台。

网络诊断建议：

```bash
curl -I https://dash.cloudflare.com
curl -I https://pages.cloudflare.com
curl -I https://api.cloudflare.com/client/v4/user/tokens/verify
```

如果用户在中国大陆访问 `.pages.dev` 预览页不稳定，说明 Cloudflare 官方对中国大陆链路有延迟和可靠性挑战描述；免费/普通 Pages 项目不等同于 Cloudflare China Network。面向中国大陆评审时，建议让目标用户先打开预览链接测试，必要时准备替代方案。

### 4. 构建

优先使用项目包管理器和已有脚本：

```bash
npm run build
pnpm run build
yarn build
```

如果项目已经封装好部署命令，例如：

```bash
npm run deploy
```

先确认它不会上传整个仓库或敏感目录，再执行。

### 5. 验证发布目录

部署前确认：

- 发布目录存在，并包含 `index.html` 或明确入口。
- 资源引用没有明显缺失。
- 如果页面需要浏览器验证，启动本地预览并检查桌面和移动端首屏。
- 发布目录中没有 `.env`、日志、数据库、源码缓存、`node_modules`。

### 6. 部署到 Cloudflare Pages

确认 Wrangler 可用：

```bash
wrangler --version
wrangler whoami
```

如果已登录且有权限，部署：

```bash
wrangler pages deploy <publish-dir> --project-name <project-name>
```

项目名规则：

- 使用短小、可读、和 demo 主题相关的英文小写名。
- 只用字母、数字和连字符。
- 避免使用客户真实名称、内部代号或敏感业务名。

### 7. 无法使用 Cloudflare 时的降级方案

如果用户没有 Cloudflare 账号、不愿注册、网络无法访问 Cloudflare、公司网络限制登录授权，或目标评审用户打不开 `.pages.dev`：

- 先完成本地构建和安全预检，产出可发布目录或 zip 包。
- 让已有 Cloudflare 账号和可用网络的同事执行同样命令。
- 改用用户已有的平台，例如 Vercel、Netlify、GitHub Pages、对象存储静态网站、公司内网静态服务器或国内云厂商静态托管。
- 如果只是内部临时预览，可启动局域网预览服务，并提供访问方式；不要把它说成公网链接。

降级交付仍要返回：构建命令、发布目录、阻塞原因、下一步可执行命令。

### 8. 交付结果

最终回复必须包含：

- Cloudflare Pages 预览 URL。
- 发布目录。
- Cloudflare Pages 项目名。
- 使用的构建或部署命令。
- 如果基于 Git 仓库，说明当前分支和 commit；如果是本地文件，说明文件路径。
- 如果失败，说明失败阶段、关键报错和下一步动作。
- 如果发现中国大陆或公司网络访问风险，明确提醒“预览链接需要目标用户实测”，并给出替代方案。

## 常见阻塞处理

- `wrangler` 未安装：提示安装 `npm i -g wrangler` 或使用项目本地 `npx wrangler`。
- 未登录：提示运行 `wrangler login`，或让用户提供已配置好权限的环境。
- 没有 Cloudflare 账号：说明部署 Cloudflare Pages 需要账号；可注册 Free plan，或改用用户已有托管平台。
- Cloudflare 页面打不开或部署超时：提示可能是本地网络、DNS、企业代理、地区链路或 Cloudflare 风控问题；建议换用公司允许的合规网络、让有可用网络的同事部署，或改用替代托管。
- `.pages.dev` 在评审方打不开：提示 Cloudflare 免费 Pages 不保证中国大陆链路可用；让评审方换网络实测，或使用面向中国大陆稳定访问的托管/CDN。
- 构建失败：先修复构建错误，不要部署旧目录。
- Next.js 使用服务端能力：说明静态 Pages 不适用，建议改静态导出或使用 Cloudflare Pages Functions / Workers。
- 目录过大：检查是否误包含 `node_modules`、缓存、设计源文件或媒体原素材。

## 输出模板

```markdown
已部署到 Cloudflare Pages：

- 预览地址：<url>
- 项目名：<project-name>
- 发布目录：<publish-dir>
- 构建/部署命令：<command>
- 来源：<branch/commit 或 local path>

备注：<必要时说明验证结果或限制>
```
