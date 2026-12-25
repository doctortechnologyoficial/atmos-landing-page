FROM nginx:stable-alpine
COPY index.html /usr/share/nginx/html/index.html
COPY robots.txt llms.txt sitemap.xml /usr/share/nginx/html/
COPY assets/ /usr/share/nginx/html/assets/
RUN cd /usr/share/nginx/html/assets && for f in *.b64; do [ -e "$f" ] || continue; base64 -d "$f" > "${f%.b64}" && rm "$f"; done
EXPOSE 80
