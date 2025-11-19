sudo bash -c 'echo "nameserver 8.8.8.8" > /etc/resolv.conf'

dnf clean all
dnf update -y

