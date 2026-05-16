FROM ubuntu:24.04
ARG DEBIAN_FRONTEND=noninteractive

RUN apt update
RUN apt install apache2 php libapache2-mod-php php-mysql zip unzip mariadb-server mariadb-client -y 
RUN apt-get install -y php-dev pkg-config build-essential
RUN apt install dos2unix nano git cron -y
RUN apt install telnet iputils-ping -y
RUN apt clean && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www
COPY ./*.sh .

# conversion to unix style line endinf
RUN dos2unix /var/www/*.sh
RUN chmod u=rwx,go=r *.sh

# CMD ["/var/www/cron_scripts.sh"]
ENTRYPOINT ["/var/www/cron_scripts.sh"]