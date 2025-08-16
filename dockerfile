FROM ubuntu
RUN apt update && apt install apache2 -y && apt clean
COPY index.html /var/www/html/index.html
CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]
EXPOSE 80
