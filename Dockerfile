FROM tomcat:10.1-jdk21
RUN rm -rf /usr/local/tomcat/webapps/*
COPY thuysinhviet.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 10000
CMD sed -i "s/port=\"8080\"/port=\"${PORT:-10000}\"/" /usr/local/tomcat/conf/server.xml && sed -i 's/port="8005"/port="-1"/' /usr/local/tomcat/conf/server.xml && catalina.sh run
