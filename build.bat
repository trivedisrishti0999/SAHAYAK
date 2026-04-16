
@echo off
echo Starting Sahayak compilation...

if not exist "src\main\webapp\WEB-INF\classes\com\sahayak" mkdir "src\main\webapp\WEB-INF\classes\com\sahayak"

javac -cp "src\main\webapp\WEB-INF\lib\servlet-api.jar;src\main\webapp\WEB-INF\lib\mysql-connector-j-9.6.0.jar" -d "src\main\webapp\WEB-INF\classes" "src\main\java\com\sahayak\DBConnection.java"

echo Errorlevel: %errorlevel%

if %errorlevel% == 0 (
    echo SUCCESS - Compilation done!
) else (
    echo FAILED - Check errors above!
)

echo Checking output...
dir "src\main\webapp\WEB-INF\classes\com\sahayak"

pause



