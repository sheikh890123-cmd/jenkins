FROM nginxinc/nginx-unprivileged:alpine

USER root
RUN rm -rf /usr/share/nginx/html/*
COPY index.html /usr/share/nginx/html/
RUN chmod 644 /usr/share/nginx/html/index.html

USER nginx

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
