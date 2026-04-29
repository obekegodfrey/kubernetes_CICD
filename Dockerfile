FROM ubuntu:latest
MAINTAINER obekegodfrey2@gmail.com
RUN apt install -y httpd \
 zip \
    unzip \
ADD https://www.free-css.com/assets/files/free-css-templates/download/page254/photogenic.zip /var/www/html/
WORKDIR /var/www/html/
RUN unzip photogenic.zip 
RUN cp -rvf photogenic/* .
RUN rm -rf photogenic photogenic.zip
EXPOSE 80
CMD ["/usr/sbin/htttpd", "-D", "FOREGROUND"]