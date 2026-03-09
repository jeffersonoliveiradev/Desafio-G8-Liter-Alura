@echo off
echo ===============================================
echo    VERIFICACAO DA VERSAO DO JAVA
echo ===============================================
echo.

echo Verificando versao do Java...
java -version 2>&1 | findstr /i "version" > temp_java_version.txt

for /f "tokens=3" %%i in (temp_java_version.txt) do (
    set JAVA_VERSION_STRING=%%i
    goto :found_version
)

:found_version
del temp_java_version.txt

echo.
echo Versao encontrada: %JAVA_VERSION_STRING%
echo.

echo %JAVA_VERSION_STRING% | findstr /r "\"1\.[0-8]\." >nul
if %errorlevel%==0 (
    echo ❌ INCOMPATIVEL: Java 8 ou anterior
    echo    Esta aplicacao requer Java 17+
    goto :incompatible
)

echo %JAVA_VERSION_STRING% | findstr /r "\"1[0-6]\." >nul
if %errorlevel%==0 (
    echo ❌ INCOMPATIVEL: Java 9-16
    echo    Esta aplicacao requer Java 17+
    goto :incompatible
)

echo %JAVA_VERSION_STRING% | findstr /r "\"1[7-9]\." >nul
if %errorlevel%==0 (
    echo ✅ COMPATIVEL: Java 17+
    goto :compatible
)

echo %JAVA_VERSION_STRING% | findstr /r "\"[2-9][0-9]\." >nul
if %errorlevel%==0 (
    echo ✅ COMPATIVEL: Java 17+
    goto :compatible
)

echo ⚠️ Nao foi possivel determinar a versao
goto :end

:compatible
echo.
echo ===============================================
echo  JAVA COMPATIVEL - PODE EXECUTAR A APLICACAO
echo ===============================================
echo.
echo Para executar a aplicacao:
echo   mvn clean spring-boot:run
echo.
goto :end

:incompatible
echo.
echo ===============================================
echo     JAVA INCOMPATIVEL - ATUALIZACAO NECESSARIA
echo ===============================================
echo.
echo Downloads recomendados:
echo   Eclipse Temurin: https://adoptium.net/
echo   Oracle JDK:      https://oracle.com/java/technologies/downloads/
echo.
echo Escolha Java 17 LTS ou superior
echo.

:end
pause
