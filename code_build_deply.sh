# cd /tmp/
 # wget https://archive.apache.org/dist/maven/maven-3/3.9.9/binaries/apache-maven-3.9.9-bin.zip
 # unzip apache-maven-3.9.9-bin.zip
 # cp -r apache-maven-3.9.9 /usr/local/maven3.9
 # export MAVEN_OPTS="-Xmx512m"
 DownloadSourcecode
 # git clone -b local https://github.com/hkhcoder/vprofile-project.git
 Updateconfiguration
 # cd vprofile-project
 # vim src/main/resources/application.properties
 # Update file with backend server details
 Buildcode
 Runbelowcommandinsidetherepository(vprofile-project)
 # /usr/local/maven3.9/bin/mvn install
 Deployartifact
 # systemctl stop tomcat
 # rm -rf /usr/local/tomcat/webapps/ROOT*
 # cp target/vprofile-v2.war /usr/local/tomcat/webapps/ROOT.war
 # systemctl start tomcat
 # chown tomcat.tomcat /usr/local/tomcat/webapps -R
 # systemctl restart tomcat