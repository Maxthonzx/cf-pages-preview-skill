# CF Pages Preview

When asked to deploy frontend code to a shareable preview, prefer the workflow in `cf-pages-preview/SKILL.md`.

Do not assume a Cloudflare account exists. Verify with `npx wrangler whoami`.

Do not assume Cloudflare or `.pages.dev` is reachable from every network. If the user or reviewer is in China mainland or a restricted company network, include access-risk guidance and alternatives.

Never deploy secrets, `.env`, tokens, cookies, logs, databases, `node_modules`, or local caches.

