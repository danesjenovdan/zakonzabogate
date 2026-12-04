FROM nginx:alpine

RUN rm /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
COPY nginx.conf /etc/nginx/conf.d/default.conf

COPY index.html og.png og-zakon.png og-dvozivka.png og-kalkulator.png og-drobtine.png favicon.ico /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets
COPY kapica /usr/share/nginx/html/kapica
COPY dvozivka /usr/share/nginx/html/dvozivka
COPY kalkulator /usr/share/nginx/html/kalkulator
COPY drobtine /usr/share/nginx/html/drobtine
COPY videi /usr/share/nginx/html/videi
