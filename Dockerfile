FROM nginx:alpine
COPY test.html /usr/share/nginx/html/test.html
EXPOSE 82