# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Landing page for the game **Bullet Hero** (bullethero.space). A [Zola](https://www.getzola.org/) static site (v0.21.0), built into a Docker image that serves the generated files with nginx. There is no JavaScript build step, no package manager, and no test suite — the whole site is currently a single hand-written HTML page.

## Commands

```bash
zola serve      # local dev server with live reload (http://127.0.0.1:1111)
zola build      # generate ./public (gitignored)
zola check      # validate links and content

docker build -t bullethero.space .          # build the production image
docker run -d --name bullethero.space -p 8081:8081 bullethero.space
```

Deployment on the server (scripts **must** be run from inside `shell/` — they use `./../` relative paths):

```bash
cd shell
sudo sh _restart.sh   # stop -> rm -> cp (copies nginx vhosts + docker build) -> start
sudo sh _certbot.sh   # re-issue TLS certs, required after every _restart.sh
```

`_certbot.sh` must follow `_restart.sh` because `cp.sh` overwrites `/etc/nginx/sites-available/*` with the plain-HTTP configs from `nginx/`, wiping the TLS blocks certbot previously injected there.

## Architecture

Two-layer nginx setup:

1. **Host nginx** (`nginx/bullethero.space`, `nginx/bullethero.ru`, `nginx/www.bullethero.space`) terminates TLS and proxies `bullethero.space` to `127.0.0.1:8081`. The `.ru` and `www.` vhosts are pure 301 redirects to the apex `.space` domain. These files are copied into `/etc/nginx/sites-available/` and symlinked into `sites-enabled/` by `shell/cp.sh`.
2. **Container nginx** (`nginx/nginx.conf`, baked into the image) listens on `8081` and serves the Zola output from `/usr/share/nginx/html`, with gzip and a `404.html` error page.

The Dockerfile is a two-stage build: `ghcr.io/getzola/zola` runs `zola build`, then `/project/public` is copied into an `nginx:alpine` stage.

## Content model

Zola's usual conventions do **not** apply here yet:

- There is no `base.html` and no template inheritance. Each template is a standalone, self-contained HTML document with its CSS inlined in a `<style>` block. `compile_sass = true` is set in `config.toml` but there is no `sass/` directory.
- `templates/index.html` does **not** render `{{ section.content }}`. Editing the landing page means editing that file directly, not `content/_index.md`, whose body is unused — the file exists only to make Zola emit the index route.
- `templates/privacy-policy.html` *does* render `{{ page.content | safe }}`, so `/privacy-policy/` is edited in `content/privacy-policy.md` (bilingual EN/RU, selected in the front matter via `template = "privacy-policy.html"`). Its two top-level headings use raw `<h1 id="english">` / `<h1 id="russian">` HTML so the language switcher has stable anchors.
- `templates/404.html` is a placeholder containing the literal text `404`. `static/404.png` is unreferenced.

External links live inline in `templates/index.html`: Steam store page, Discord invite, YouTube channel and trailer embed. Google Play and App Store buttons are placeholders (`href="#"`).

## Known inconsistencies

- `docker-compose.yml` maps `80:1111`, but the container's nginx listens on `8081`, and it tags the image `bullethero-space` while every shell script uses `bullethero.space`. The compose file is not used by the deploy scripts — prefer `shell/` or plain `docker run`.
- `nginx/nginx.conf` has a stray server-level `root /app/public;` that is overridden by the `root` inside `location /`.
