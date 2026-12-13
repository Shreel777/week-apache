FROM httpd:latest

COPY apache/html/ /usr/local/apache/htdocs


EXPOSE 80

CMD ["httpd-foreground"]
