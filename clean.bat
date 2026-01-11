@echo off
echo 正在清理项目...
echo.

REM 尝试使用Maven清理，忽略错误
call mvn clean -Dmaven.clean.failOnError=false 2>nul

REM 如果Maven清理失败，手动清理（排除tomcat目录）
if exist target (
    echo 手动清理target目录（保留tomcat目录）...
    if exist target\classes rmdir /s /q target\classes
    if exist target\generated-sources rmdir /s /q target\generated-sources
    if exist target\maven-archiver rmdir /s /q target\maven-archiver
    if exist target\maven-status rmdir /s /q target\maven-status
    if exist target\taobao-simple rmdir /s /q target\taobao-simple
    if exist target\taobao-simple.war del /f /q target\taobao-simple.war
    echo 清理完成（tomcat目录已保留）
) else (
    echo target目录不存在
)

echo.
echo 清理完成！
pause

