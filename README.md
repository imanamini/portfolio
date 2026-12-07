# imanamini.ir — Angular Portfolio

Personal portfolio site for Iman Amini, built with Angular 21 (standalone components, lazy-loaded routes).

## Routes
| Path | Description |
|------|-------------|
| `/` | Home |
| `/resume` | Resume / CV |

## Development

```bash
npm install
npx ng serve
# → http://localhost:4200
```

## Deploy (Darkube)

The site runs on Hamravesh Darkube as a static container, next to the API
(`server/`, app `portfolio-api`). Nothing is served from GitHub Pages.

- `Dockerfile` (repo root) builds the Angular app and serves `dist/` with nginx on port 8080.
- `nginx.conf` sends unknown routes to `index.html` (SPA), returns 404 for missing files,
  and keeps `index.html` / `ngsw-worker.js` / `ngsw.json` uncached so new builds reach the service worker.
- On every push to `develop`, GitHub Actions (`.github/workflows/deploy.yml`) builds the image,
  pushes it to `registry.hamdocker.ir/xpcard/portfolio-web` and deploys Darkube app `portfolio-web`
  (Asiatech, Iran). Needs repo secrets `DOCKER_AUTH_CONFIG`, `DEPLOY_TOKEN_PORTFOLIO_WEB_XPCARD_HAMRAVESH_C11`,
  `APP_ID_PORTFOLIO_WEB_XPCARD_HAMRAVESH_C11` (values in the app's CI/CD tab on Darkube).

Test the image locally:

```bash
docker build -t portfolio-web . && docker run --rm -p 8080:8080 portfolio-web
```

## Tech Stack
- Angular 21 (standalone, lazy routes)
- SCSS
- Darkube (nginx container), custom domain imanamini.ir
