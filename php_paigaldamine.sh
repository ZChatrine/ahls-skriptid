#!/bin/bash
# php paigaldusskript

if [ "$(whoami)" != "root" ]; then
    echo "Seda skripti võib käivitada ainult root!"
    exit 1
fi

echo "Kontrollime, kas PHP on paigaldatud..."

PHP=$(dpkg-query -W -f='${Status}' php 2>/dev/null | grep -c "ok installed")

if [ "$PHP" -eq 0 ]; then
    echo "Paigaldame php ja vajalikud lisad..."
    apt update -y
    apt install -y php libapache2-mod-php php-mysql
    echo "PHP on paigaldatud."
    which php
elif [ "$PHP" -eq 1 ]; then
    echo "PHP on juba paigaldatud."
    which php
else
    echo "PHP olek on tundmatu."
fi
