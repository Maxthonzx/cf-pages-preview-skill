# CF Pages Preview for Trae

当用户要求把前端 demo、HTML 原型、静态站点、活动页、H5 页面部署到 Cloudflare Pages / CF Pages，或要求生成可分享预览链接时，执行 `cf-pages-preview/SKILL.md`。

最低流程：

1. 识别项目类型和最终发布目录。
2. 构建项目，确认发布目录存在且有入口文件。
3. 扫描 `.env`、API Key、Token、Cookie、日志、数据库、`node_modules`、缓存和隐私数据。
4. 检查 Cloudflare 账号和 Wrangler 登录态：`npx wrangler whoami`。
5. 如果用户没有 Cloudflare 账号，说明 Cloudflare Pages 部署需要账号，可注册 Free plan，或改用其他托管平台。
6. 如果 Cloudflare Dashboard、Wrangler 登录、API 或 `.pages.dev` 在用户网络不可达，提示可能与地区、运营商、企业网络、DNS 或 Cloudflare 风控有关，并给出替代方案。
7. 条件满足后再执行：`npx wrangler pages deploy <publish-dir> --project-name <project-name>`。

不要要求用户粘贴 token、cookie、OAuth 凭据或其他敏感信息。

