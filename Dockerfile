
FROM nginx:alpine

# Remove default website
RUN rm -rf /usr/share/nginx/html/*

# Copy only required website files
COPY index.html /usr/share/nginx/html/
COPY style.css /usr/share/nginx/html/


# Use non-root user
USER nginx

# Expose port
EXPOSE 8080

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
