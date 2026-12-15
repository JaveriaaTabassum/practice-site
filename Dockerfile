FROM nginx:1.27-alpine

# Replace the default site config with one that listens on 8082
RUN rm -f /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/practice.conf

# Static website files
COPY public/ /usr/share/nginx/html/

EXPOSE 8082

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8082/healthz || exit 1

CMD ["nginx", "-g", "daemon off;"]
