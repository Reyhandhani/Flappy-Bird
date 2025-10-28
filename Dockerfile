# ===== Stage 1: Build Flutter Web =====
FROM ghcr.io/cirruslabs/flutter:3.16.9 AS build
WORKDIR /app

# Enable web & ambil dependency
RUN flutter config --enable-web
COPY . .
RUN flutter pub get \
 && flutter build web --release

# ===== Stage 2: Nginx untuk serving =====
FROM nginx:alpine
RUN rm -rf /usr/share/nginx/html/*
COPY --from=build /app/build/web /usr/share/nginx/html
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://localhost/ || exit 1
CMD ["nginx", "-g", "daemon off;"]