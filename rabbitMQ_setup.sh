LogintotheRabbitMQvm
 $ vagrant ssh rmq01
 VerifyHostsentry, ifentriesmissingupdatetheitwithIPandhostnames
 # cat /etc/hosts
 UpdateOSwithlatestpatches
 # dnf update -y
 SetEPELRepository
 # dnf install epel-release -y
 InstallDependencies
 # sudo dnf install wget -y
 # dnf -y install centos-release-rabbitmq-38
 # dnf --enablerepo=centos-rabbitmq-38 -y install rabbitmq-server
 # systemctl enable--now rabbitmq-server
 Setupaccesstousertestandmakeitadmin
 # sudo sh -c 'echo "[{rabbit, [{loopback_users, []}]}]." > /etc/rabbitmq/rabbitmq.config'
 # sudo rabbitmqctl add_user test test
 # sudo rabbitmqctl set_user_tags test administrator
 # rabbitmqctl set_permissions-p / test ".*" ".*" ".*"
 # sudo systemctl restart rabbitmq-server
 Startingthefirewallandallowingtheport5672toaccessrabbitmq
 # sudo systemctl start firewalld
 # sudo systemctl enable firewalld
 # firewall-cmd--add-port=5672/tcp
 # firewall-cmd--runtime-to-permanent
 # sudo systemctl start rabbitmq-server
 # sudo systemctl enable rabbitmq-server
 # sudo systemctl status rabbitmq-server