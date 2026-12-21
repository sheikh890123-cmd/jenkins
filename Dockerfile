FROM nginxinc/nginx-unprivileged:alpine

USER root
RUN rm -rf /usr/share/nginx/html/*
COPY --chown=nginx:nginx index.html /usr/share/nginx/html/
USER nginx

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
