# Static site image for Darkube: build the Angular app, then serve it with nginx.
FROM node:24-alpine AS build
WORKDIR /app
RUN npm install -g pnpm@10.12.1
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile
COPY angular.json tsconfig.json tsconfig.app.json ngsw-config.json ./
COPY public ./public
COPY src ./src
RUN npx ng build --base-href /

FROM nginx:1.29-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist/resume-app/browser /usr/share/nginx/html
EXPOSE 8080
