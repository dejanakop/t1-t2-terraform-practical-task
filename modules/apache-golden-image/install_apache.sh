#!/bin/bash
sudo apt update
sudo apt install apache2 -y
sudo systemctl enable --now apache2

HOSTNAME=$(hostname)

cat > /var/www/html/index.html <<HTML
<!DOCTYPE html>
<html>
  <head>
    <title>T1->T2 Terraform Practical Task</title>
  </head>
  <body>
    <h1>Host: ${HOSTNAME}</h1>
  </body>
</html>
HTML