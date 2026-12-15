
FROM nginx:1.27-alpine

# Remove default Nginx configuration
RUN rm -f /etc/nginx/conf.d/default.conf

# Copy custom Nginx configuration
COPY nginx.conf /etc/nginx/conf.d/practice.conf

# Copy website files
COPY public/ /usr/share/nginx/html/

# Container listens on port 8082
EXPOSE 8082

# Check whether the website is healthy
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://127.0.0.1:8082/healthz || exit 1

# Start Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]

