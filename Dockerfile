FROM nginxinc/nginx-unprivileged:alpine

USER root
RUN rm -rf /usr/share/nginx/html/*
COPY --chown=nginx:nginx index.html /usr/share/nginx/html/
USER nginx

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
