# AGENTS.md：CF Pages Preview

当用户要求把前端 demo、HTML 原型、静态站点或活动页“发给同事看”“生成预览链接”“部署到 Cloudflare Pages / CF Pages”时，按 `cf-pages-preview/SKILL.md` 执行。

兼容任意 Agent 的最小规则：

- 先构建和安全预检，再部署。
- 先检查 Cloudflare 账号、Wrangler 登录态和网络可达性。
- 用户没有 Cloudflare 账号时，不要尝试绕过；提示注册 Free plan、登录 Wrangler，或改用已有托管平台。
- 中国大陆或企业网络访问 Cloudflare / `.pages.dev` 可能不稳定，不能承诺一定可访问；遇到墙、DNS、超时、验证码、登录失败时，提示使用合规网络、找有权限同事部署，或使用替代托管。
- 不要上传 `.env`、密钥、Cookie、Token、日志、数据库、`node_modules`、隐私数据或本地缓存。

