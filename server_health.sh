set -x

  whoami
      hostname
     uname -r
      sudo adduser subha 
      cat /etc/passwd/
      cat /etc/passwd
     free -h
     top
    nproc
     du -sh
     df -h
    touch app.log
    chmod 644 app.log
     ls -l app.log
     sudo chown subha:subha app.log
     ls -ldr app.log
    sudo apt update
     sudo yum update
    sudo yum install nginx -y
    sudo systemctl status nginx
    sudo tail -f /var/log/nginx/access.log
     nginx -v
     which nginx
    sudo nginx -t
    ps aux | grep '[n]ginx'
   sudo ss -tulnp | grep ':80'
     curl -I http://localhost
   sudo ls -lah /var/log/nginx/
    sudo tail -f /var/log/nginx/access.log
