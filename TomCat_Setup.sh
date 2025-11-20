TOMCAT SETUP
 Login to the tomcat vm
 $ vagrant ssh app01
 Verify Hosts entry, if entries missing update the it with IP and hostnames
 # cat /etc/hosts
 Update OS with latest patches
 # dnf update -y
 Set Repository
 # dnf install epel-release -y
 Install Dependencies
 # dnf -y install java-17-openjdk java-17-openjdk-devel
 # dnf install git wget -y
 Change dir to /tmp
 # cd /tmp/
 Download & Tomcat Package
 # wget https://archive.apache.org/dist/tomcat/tomcat-10/v10.1.26/bin/apache-tomcat-10.1.26.tar.gz
 # tar xzvf apache-tomcat-10.1.26.tar.gz
 Add tomcat user
 # useradd --home-dir /usr/local/tomcat --shell /sbin/nologin tomcat
Copydatatotomcathomedir
 # cp -r /tmp/apache-tomcat-10.1.26/* /usr/local/tomcat/
 Maketomcatuserownerof tomcathomedir
 # chown -R tomcat.tomcat /usr/local/tomcat
 Setupsystemctlcommandfortomcat
 Createtomcatservicefile
 # vi /etc/systemd/system/tomcat.service
 Updatethefilewithbelowcontent
 [Unit]
 Description=Tomcat
 After=network.target
 [Service]
 User=tomcat
 Group=tomcat
 WorkingDirectory=/usr/local/tomcat
 Environment=JAVA_HOME=/usr/lib/jvm/jre
 Environment=CATALINA_PID=/var/tomcat/%i/run/tomcat.pid
 Environment=CATALINA_HOME=/usr/local/tomcat
 Environment=CATALINE_BASE=/usr/local/tomcat
 ExecStart=/usr/local/tomcat/bin/catalina.sh run
 ExecStop=/usr/local/tomcat/bin/shutdown.sh
 RestartSec=10
 Restart=always
 [Install]
 WantedBy=multi-user.target
Reload systemd files
 # systemctl daemon-reload
 Start & Enable service
 # systemctl start tomcat
 # systemctl enable tomcat
 Enabling the firewall and allowing port 8080 to access the tomcat
 # systemctl start firewalld
 # systemctl enable firewalld
 # firewall-cmd--get-active-zones
 # firewall-cmd--zone=public--add-port=8080/tcp--permanent
 # firewall-cmd--reload