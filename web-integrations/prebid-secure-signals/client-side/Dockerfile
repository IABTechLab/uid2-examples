FROM nginx:1.31.11-alpine-slim@sha256:16e1ee2677b0d3bd86f318c5d92e53e77fd84ee60a51313f712b805367059865

# Install gettext for envsubst
RUN apk add --no-cache gettext

# Copy static files
COPY client-side/app.css /usr/share/nginx/html/
COPY client-side/ads.css /usr/share/nginx/html/
COPY client-side/ads.js /usr/share/nginx/html/
COPY prebid.js /usr/share/nginx/html/

# Copy config and HTML template
COPY client-side/default.conf /etc/nginx/conf.d/default.conf
COPY client-side/index.html /usr/share/nginx/html/index.template.html
COPY client-side/entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["nginx", "-g", "daemon off;"]

