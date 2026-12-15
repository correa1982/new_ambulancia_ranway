@echo off
REM =============================================================================
REM   SISTEMA MEDICO SGA - EJECUTOR DE TESTS AUTOMATIZADOS (.BAT)
REM =============================================================================
REM Este script ejecuta la suite de pruebas integral del sistema:
REM   - Verificacion de compilacion Python y rutas
REM   - Validacion de sintaxis en las 72 plantillas Jinja2
REM   - Comprobacion de archivos estaticos, PWA y Service Worker
REM   - Diagnostico de seguridad (CSRF y sesiones)
REM   - Pruebas de navegacion sobre los modulos asistenciales y administrativos
REM   - Generacion automatica del informe INFORME_TESTS.md
REM =============================================================================

chcp 65001 > nul
cls

echo =============================================================================
echo   INICIANDO PRUEBAS DEL SISTEMA SGA - CORRECCION Y DIAGNOSTICO COMPLETO
echo =============================================================================
echo.

REM Verificar que Python este instalado y disponible en el PATH
python --version > nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR CRITICO] Python no se encuentra instalado o no esta configurado en el PATH.
    echo Por favor instale Python 3.10 o superior para ejecutar las pruebas.
    echo.
    pause
    exit /b 1
)

REM Ejecutar la suite de pruebas
python test_suite.py %*
set TEST_STATUS=%ERRORLEVEL%

echo.
if %TEST_STATUS% EQU 0 (
    echo =============================================================================
    echo   [RESULTADO] TODAS LAS PRUEBAS PRINCIPALES FINALIZARON SATISFACTORIAMENTE.
    echo   Revise el informe completo generado en: INFORME_TESTS.md
    echo =============================================================================
) else (
    echo =============================================================================
    echo   [RESULTADO] SE IDENTIFICARON NOVEDADES O FALLAS EN LA EJECUCION.
    echo   Consulte los detalles y el diagnostico en: INFORME_TESTS.md
    echo =============================================================================
)

echo.
REM Si no se pasa el parametro --no-pause, esperar a que el usuario presione una tecla
if "%1" NEQ "--no-pause" (
    pause
)

exit /b %TEST_STATUS%
