FROM nginxinc/nginx-unprivileged:alpine

USER root
RUN rm -rf /usr/share/nginx/html/*
COPY index.html /usr/share/nginx/html/
RUN chmod 644 /usr/share/nginx/html/index.html && \
    sed -i 's/listen\s*8080;/listen 8081;/g' /etc/nginx/conf.d/default.conf

USER nginx

EXPOSE 8081

CMD ["nginx", "-g", "daemon off;"]
