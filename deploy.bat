@echo off
echo ================================
echo    Deploying Sahayak...
echo ================================

set CATALINA_HOME=C:\apache-tomcat-10.1.52
set JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-25.0.2.10-hotspot

echo Step 1: Compiling Java files...
cd C:\Sahayak
javac -cp "src\main\webapp\WEB-INF\lib\servlet-api.jar;src\main\webapp\WEB-INF\lib\mysql-connector-j-9.6.0.jar" -sourcepath "src\main\java" -d "src\main\webapp\WEB-INF\classes" "src\main\java\com\sahayak\DBConnection.java" "src\main\java\com\sahayak\User.java" "src\main\java\com\sahayak\UserDAO.java" "src\main\java\com\sahayak\LoginServlet.java" "src\main\java\com\sahayak\RegisterServlet.java" "src\main\java\com\sahayak\LogoutServlet.java" "src\main\java\com\sahayak\BookingServlet.java" "src\main\java\com\sahayak\UpdateBookingServlet.java"

if %errorlevel% neq 0 (
    echo Compilation FAILED!
    pause
    exit
)
echo Compilation SUCCESS!

echo Step 2: Stopping Tomcat...
call C:\apache-tomcat-10.1.52\bin\shutdown.bat
timeout /t 5 /nobreak

echo Step 3: Removing old deployment...
if exist "C:\apache-tomcat-10.1.52\webapps\sahayak.war" del "C:\apache-tomcat-10.1.52\webapps\sahayak.war"
if exist "C:\apache-tomcat-10.1.52\webapps\sahayak" rmdir /s /q "C:\apache-tomcat-10.1.52\webapps\sahayak"

echo Step 4: Creating WAR file...
cd C:\Sahayak\src\main\webapp
jar -cvf sahayak.war .
copy sahayak.war "C:\apache-tomcat-10.1.52\webapps\"

echo Step 5: Starting Tomcat...
call C:\apache-tomcat-10.1.52\bin\startup.bat

echo ================================
echo    Deployment Complete!
echo    Visit: http://localhost:8080/sahayak/login
echo ================================
pause
