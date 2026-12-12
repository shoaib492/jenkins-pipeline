FROM nginx:alpine
COPY index.html styles.css /usr/share/nginx/html/
EXPOSE 85:80
CMD ["nginx", "-g", "daemon off;"]
