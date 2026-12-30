FROM node:24-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginxinc/nginx-unprivileged:stable-alpine
# take Alpine security fixes that the base image does not have yet
USER root
RUN apk upgrade --no-cache
COPY --from=build /app/dist /usr/share/nginx/html
USER 101
EXPOSE 8080
