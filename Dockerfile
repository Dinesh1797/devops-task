# Simple, small nginx-based image serving a static "Hello, World"
FROM nginx:1.25-alpine
COPY ./src /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]