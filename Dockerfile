FROM nginx:alpine
COPY index.html styles.css /usr/share/nginx/html/
EXPOSE 65:80
CMD ["nginx", "-g", "daemon off;"]
RUN apk add --no-cache git
