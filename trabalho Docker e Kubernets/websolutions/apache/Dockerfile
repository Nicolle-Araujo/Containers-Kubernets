FROM httpd:2.4-alpine
COPY ./index.html /usr/local/apache2/htdocs/index.html
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s CMD wget --no-verbose --tries=1 --spider http://localhost/ || exit 1