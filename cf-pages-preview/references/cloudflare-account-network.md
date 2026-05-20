# Cloudflare 账号与网络说明

## 账号

Cloudflare Pages 部署需要 Cloudflare 账号。普通 demo 通常可以从 Cloudflare Free plan 开始，但仍需要注册、登录和授权 Wrangler。

检查命令：

```bash
npx wrangler whoami
```

未登录时：

```bash
npx wrangler login
```

不要要求用户粘贴 token、cookie 或 OAuth 凭据。

## 中国大陆和企业网络访问

不要承诺 Cloudflare Pages 或 `.pages.dev` 在所有中国大陆网络都稳定可用。可能遇到：

- Cloudflare Dashboard 打不开。
- `wrangler login` 浏览器授权卡住。
- API 请求超时。
- `.pages.dev` 预览页在用户或评审方网络打不开。
- DNS 解析异常、企业代理拦截、验证码或 Cloudflare 风控挑战。

建议动作：

```bash
curl -I https://dash.cloudflare.com
curl -I https://pages.cloudflare.com
curl -I https://api.cloudflare.com/client/v4/user/tokens/verify
```

如果目标用户在中国大陆，部署完成后让目标用户实测链接。无法打开时，改用：

- 公司内网静态服务。
- 用户已有的 Vercel / Netlify / GitHub Pages。
- 对象存储静态网站。
- 国内云厂商静态托管/CDN。
- 由有 Cloudflare 账号和可用网络的同事代部署。

