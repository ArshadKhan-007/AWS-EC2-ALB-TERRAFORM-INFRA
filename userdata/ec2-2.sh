 #!/bin/bash

sudo apt update -y

sudo apt install nginx -y

sudo systemctl start nginx
sudo systemctl enable nginx

echo "Response from Server 2" > /var/www/html/index.html