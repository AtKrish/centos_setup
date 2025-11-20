 LogintotheNginxvm
 $ vagrant ssh web01
 $ sudo -i
 VerifyHostsentry, ifentriesmissingupdatetheitwithIPandhostnames
 # cat /etc/hosts
 UpdateOSwithlatestpatches
 # apt update
 # apt upgrade
 Installnginx
 # apt install nginx -y
 CreateNginxconf file
 # vi /etc/nginx/sites-available/vproapp
 Updatewithbelowcontent
 upstream vproapp {
 server app01:8080;
 }
 server {
 listen 80;
 location / {
 proxy_pass http://vproapp;
 }
 }
 Removedefaultnginxconf
 # rm -rf /etc/nginx/sites-enabled/default
 Createlinktoactivatewebsite
 # ln-s /etc/nginx/sites-available/vproapp /etc/nginx/sites-enabled/vproapp
 RestartNginx
 #systemctl restartnginx