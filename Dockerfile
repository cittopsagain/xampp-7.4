# --------------------------------------------------
# Base image: Ubuntu 22.04 LTS
# --------------------------------------------------
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Manila

# --------------------------------------------------
# Base packages
# --------------------------------------------------
RUN apt-get update && apt-get install -y \
    wget \
    tar \
    gcc \
    make \
    libpcre3-dev \
    libssl-dev \
    libexpat1-dev \
    perl \
    tzdata \
    cron \
    acl \
    unzip \
    libaio1 \
    net-tools \
    ca-certificates \
    && ln -sf /usr/share/zoneinfo/Asia/Manila /etc/localtime \
    && echo "Asia/Manila" > /etc/timezone \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# --------------------------------------------------
# Install XAMPP PHP 7.4.33
# --------------------------------------------------
WORKDIR /tmp

RUN wget -O xampp-installer.run \
    "https://sourceforge.net/projects/xampp/files/XAMPP%20Linux/7.4.33/xampp-linux-x64-7.4.33-0-installer.run/download" \
    && chmod +x xampp-installer.run \
    && ./xampp-installer.run --mode unattended > /var/log/xampp-install.log 2>&1 \
    && rm -f xampp-installer.run

# --------------------------------------------------
# Scripts & cron
# --------------------------------------------------
RUN mkdir -p /home/scripts
COPY scripts/db_backup.sh /home/scripts/db_backup.sh
RUN chmod +x /home/scripts/db_backup.sh

# Run backup every 4 hours
RUN crontab -l 2>/dev/null | \
    { cat; echo "0 */4 * * * /home/scripts/db_backup.sh"; } | crontab -

# --------------------------------------------------
# Expose ports
# --------------------------------------------------
EXPOSE 80 443 3307

# --------------------------------------------------
# Start services
# --------------------------------------------------
CMD ["/bin/bash", "-c", "\
    setfacl -R -m u:daemon:rwx /opt/lampp/htdocs && \
    chown -R mysql:mysql /opt/lampp/var/mysql && \
    /opt/lampp/lampp start > /var/log/xampp-start.log 2>&1 && \
    service cron start && \
    tail -f /var/log/xampp-start.log"]
