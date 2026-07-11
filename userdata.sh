#!/bin/bash

yum update -y

yum install httpd -y

systemctl start httpd

systemctl enable httpd

echo "<h1>Hello from Terraform AWS Web Server</h1>" > /var/www/html/index.html