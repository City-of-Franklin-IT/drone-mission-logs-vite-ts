# Build stage
FROM node:22.22-alpine AS build
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# Serve stage
FROM nginx:alpine
RUN cat > /etc/nginx/conf.d/default.conf <<'NGINX'
server {
  listen 8003;
  root /usr/share/nginx/html;

  location = /healthz {

    access_log off;

    default_type text/plain;

    return 200 ok;

  }


  location /drone-missions/assets/ {
    expires 1y;
    add_header Cache-Control "public, immutable";
  }

  location /drone-missions {
    try_files $uri $uri/ /drone-missions/index.html;
  }

  location = / {
    return 302 /drone-missions/;
  }
}
NGINX

COPY --from=build /app/dist /usr/share/nginx/html/drone-missions

EXPOSE 8003
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8003/healthz || exit 1
CMD ["nginx", "-g", "daemon off;"]
