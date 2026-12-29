@echo off
setlocal EnableExtensions
pushd "%~dp0" || exit /b 1
set "ROOT=%CD%"
if not defined LATEXMK set "LATEXMK=latexmk"
if not defined LATEXMKRC set "LATEXMKRC=%ROOT%\latexmkrc"
set "IS_DEFAULT=0"

if "%~1"=="" goto :default

:arg_loop
if "%~1"=="" goto :done
set "TARGET=%~1"
call :dispatch "%TARGET%"
if errorlevel 1 goto :fail
shift
goto :arg_loop

:default
set "IS_DEFAULT=1"
echo [default] unpack classes, copy cls, build documentation, then all templates
call :run_cls
if errorlevel 1 goto :fail
call :copy_classes
if errorlevel 1 goto :fail
call :run_doc_only
if errorlevel 1 goto :fail
call :run_templates
if errorlevel 1 goto :fail
goto :done

:done
echo.
echo [DONE]
if "%IS_DEFAULT%"=="1" pause
popd
exit /b 0

:fail
echo.
echo [FAILED]
if "%IS_DEFAULT%"=="1" pause
popd
exit /b 1

:dispatch
set "T=%~1"
if /i "%T%"=="help" goto :dispatch_help
if /i "%T%"=="cls" goto :dispatch_cls
if /i "%T%"=="doc" goto :dispatch_doc
if /i "%T%"=="templates" goto :dispatch_templates
if /i "%T%"=="all" goto :dispatch_all
if /i "%T%"=="clean" goto :dispatch_clean
if exist "%ROOT%\templates\%T%\" goto :dispatch_template
echo [ERROR] Unknown target: %T%
echo Use "make.bat help" to list targets and templates.
exit /b 1

:dispatch_help
call :show_help
exit /b %ERRORLEVEL%

:dispatch_cls
call :run_cls
exit /b %ERRORLEVEL%

:dispatch_doc
call :run_doc
exit /b %ERRORLEVEL%

:dispatch_templates
call :run_templates
exit /b %ERRORLEVEL%

:dispatch_all
call :run_all
exit /b %ERRORLEVEL%

:dispatch_clean
call :run_clean
exit /b %ERRORLEVEL%

:dispatch_template
call :build_template "%T%"
exit /b %ERRORLEVEL%

:show_help
echo hauthesis build targets:
echo   make.bat cls                 unpack src\hauthesis.ins
echo   make.bat doc                 build src\hauthesis.pdf
echo   make.bat templates           build all templates
echo   make.bat S-2_thesis          build one template by directory name
echo   make.bat all                 build doc and all templates
echo   make.bat clean               remove auxiliary files
echo   make.bat                     unpack, copy cls, build doc and all templates
echo Templates:
for /f "delims=" %%D in ('dir /b /ad /on "%ROOT%\templates" 2^>nul') do echo   %%D
exit /b 0

:run_cls
echo [cls] Unpacking classes from src\hauthesis.dtx ...
pushd "%ROOT%\src" || exit /b 1
latex -interaction=nonstopmode -halt-on-error -file-line-error hauthesis.ins
set "RC=%ERRORLEVEL%"
popd
if not "%RC%"=="0" exit /b 1
exit /b 0

:run_doc
call :run_cls
if errorlevel 1 exit /b 1
call :run_doc_only
exit /b %ERRORLEVEL%

:run_doc_only
echo [doc] Building src\hauthesis.pdf ...
pushd "%ROOT%\src" || exit /b 1
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error hauthesis.dtx
if errorlevel 1 goto :doc_fail
makeindex -s gind.ist -o hauthesis.ind hauthesis.idx
if errorlevel 1 goto :doc_fail
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error hauthesis.dtx
if errorlevel 1 goto :doc_fail
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error hauthesis.dtx
if errorlevel 1 goto :doc_fail
popd
exit /b 0

:doc_fail
popd
exit /b 1

:run_all
call :run_cls
if errorlevel 1 exit /b 1
call :run_doc_only
if errorlevel 1 exit /b 1
call :run_templates
exit /b %ERRORLEVEL%

:run_templates
echo [templates] Building all templates ...
for /f "delims=" %%D in ('dir /b /ad /on "%ROOT%\templates" 2^>nul') do (
    call :build_template "%%D"
    if errorlevel 1 exit /b 1
)
exit /b 0

:build_template
set "TPL=%~1"
set "TEX="
if not exist "%ROOT%\templates\%TPL%\" (
    echo [ERROR] Template not found: %TPL%
    exit /b 1
)
for /f "delims=" %%F in ('dir /b /a-d "%ROOT%\templates\%TPL%\*.tex" 2^>nul') do if not defined TEX set "TEX=%%F"
if not defined TEX (
    echo [ERROR] No top-level .tex entry found: templates\%TPL%
    exit /b 1
)
echo [template] %TPL% - %TEX%
"%LATEXMK%" -cd -r "%LATEXMKRC%" "%ROOT%\templates\%TPL%\%TEX%"
if errorlevel 1 exit /b 1
exit /b 0

:copy_classes
echo [copy] Copying generated class files to template directories ...
call :copy_one "hauthesis.cls" "S-2_thesis"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-binding-cover.cls" "S-0_binding-cover"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-prework.cls" "S-1_prework"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-topic-review.cls" "S-1-1_topic-review"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-taskbook.cls" "S-1-2_taskbook"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-proposal.cls" "S-1-3_proposal"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-proposal-defense.cls" "S-1-4_proposal-defense"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-translation.cls" "S-1-5_translation"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-midterm-check.cls" "S-1-6_midterm-check"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-supervisor-review.cls" "S-2-1-1_supervisor-review"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-review-defense-comments.cls" "S-2-1-2_review-defense-comments"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-supervisor-score.cls" "S-2-2-1_supervisor-score"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-review-defense-score.cls" "S-2-2-2_review-defense-score"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-defense-score.cls" "S-2-2-3_defense-score"
if errorlevel 1 exit /b 1
call :copy_one "hauthesis-defense-record.cls" "S-2-3_defense-record"
if errorlevel 1 exit /b 1
exit /b 0

:copy_one
if not exist "%ROOT%\src\%~1" (
    echo [ERROR] Missing unpacked class: src\%~1
    exit /b 1
)
if not exist "%ROOT%\templates\%~2\" (
    echo [ERROR] Missing template directory: templates\%~2
    exit /b 1
)
copy /Y "%ROOT%\src\%~1" "%ROOT%\templates\%~2\%~1" >nul
if errorlevel 1 (
    echo [ERROR] Failed to copy %~1 to templates\%~2
    exit /b 1
)
exit /b 0

:run_clean
echo [clean] Removing auxiliary files ...
powershell -NoProfile -Command "Get-ChildItem -Path . -Recurse -File -Include *.aux,*.bcf,*.bbl,*.blg,*.idx,*.ilg,*.ind,*.log,*.out,*.toc,*.xdv,*.hd,*.listing,*.synctex.gz,*.fls,*.fdb_latexmk,*.run.xml | Remove-Item -Force -ErrorAction SilentlyContinue"
exit /b 0
