# CF Pages Preview for OpenCode

OpenCode should use `AGENTS.md` first. For Cloudflare Pages preview deployments, also follow `cf-pages-preview/SKILL.md`.

Checklist:

- Identify project type and publish directory.
- Build before deployment.
- Scan for secrets and private files before deployment.
- Check Cloudflare account/login with `npx wrangler whoami`.
- If the user has no Cloudflare account, explain the account requirement and offer Free plan registration or alternative hosting.
- If Cloudflare Dashboard, Wrangler auth, API, or `.pages.dev` is unreachable, explain likely network/ISP/company-proxy/regional causes and offer fallback hosting.
- Never ask the user to paste Cloudflare tokens, cookies, OAuth credentials, or other secrets.

