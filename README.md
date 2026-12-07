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
- Darkube rebuilds on every push to `develop`.

Test the image locally:

```bash
docker build -t portfolio-web . && docker run --rm -p 8080:8080 portfolio-web
```

## Tech Stack
- Angular 21 (standalone, lazy routes)
- SCSS
- Darkube (nginx container), custom domain imanamini.ir
