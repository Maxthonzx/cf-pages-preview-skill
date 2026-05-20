# CLAUDE.md：CF Pages Preview

Use `cf-pages-preview/SKILL.md` when the user wants a frontend demo deployed to Cloudflare Pages or asks for a shareable preview link.

Key requirements:

- Check build output and sensitive files before deployment.
- Check Cloudflare account/login with `npx wrangler whoami`.
- If the user has no Cloudflare account, explain that Cloudflare Pages deployment requires an account and suggest Free plan registration or alternatives.
- If Cloudflare dashboard, Wrangler auth, API, or `.pages.dev` is unreachable from the user's network, explain likely network/ISP/company-proxy/regional causes and provide fallback hosting options.
- Never ask the user to paste secrets, tokens, cookies, or OAuth credentials.

