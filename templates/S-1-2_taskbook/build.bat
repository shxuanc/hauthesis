@echo off
setlocal EnableExtensions
pushd "%~dp0"

set "DO_CLEAN=0"
set "DO_CLEAN_CLS=0"
set "DO_HELP=0"
set "NOPAUSE=0"
:parse_args
if "%~1"=="" goto :parse_done
if /i "%~1"=="clean" set "DO_CLEAN=1"
if /i "%~1"=="cleancls" set "DO_CLEAN_CLS=1"
if /i "%~1"=="help" set "DO_HELP=1"
if /i "%~1"=="nopause" set "NOPAUSE=1"
shift
goto :parse_args
:parse_done
if "%DO_HELP%"=="1" call :show_help
if "%DO_HELP%"=="1" goto :cleanup_done
if "%DO_CLEAN%"=="1" call :clean
if "%DO_CLEAN_CLS%"=="1" call :clean_cls
if "%DO_CLEAN%"=="1" goto :cleanup_done
if "%DO_CLEAN_CLS%"=="1" goto :cleanup_done

where xelatex >nul 2>nul
if errorlevel 1 (
  echo ERROR: xelatex not found in PATH.
  goto :fail
)

echo [1/2] XeLaTeX pass 1/2 ...
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error hauthesis-taskbook.tex
if errorlevel 1 goto :fail

echo [2/2] XeLaTeX pass 2/2 ...
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error hauthesis-taskbook.tex
if errorlevel 1 goto :fail


echo.
echo [DONE] hauthesis-taskbook.pdf built successfully.
if "%NOPAUSE%"=="0" pause
popd
exit /b 0

:fail
echo.
echo [FAILED] taskbook build failed.
if "%NOPAUSE%"=="0" pause
popd
exit /b 1

:show_help
echo Usage: build.bat [options]
echo.
echo   build.bat              build the PDF and pause at the end
echo   build.bat nopause      build the PDF without pausing
echo   build.bat clean        remove auxiliary files only; no build
echo   build.bat cleancls     remove *.cls in this directory only; no build
echo   build.bat help         show this help
echo.
echo Options can be combined, e.g. build.bat clean cleancls
echo clean and cleancls do not compile; PDFs are kept.
exit /b 0

:clean
echo [clean] Removing auxiliary files ...
del /q /f *.aux *.bcf *.bbl *.blg *.idx *.ilg *.ind *.log *.out *.toc *.xdv *.hd *.listing *.synctex.gz *.fls *.fdb_latexmk *.run.xml 2>nul
exit /b 0

:clean_cls
echo [cleancls] Removing *.cls files ...
del /q /f *.cls 2>nul
exit /b 0

:cleanup_done
popd
exit /b 0
