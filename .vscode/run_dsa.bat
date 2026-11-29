@echo off
set "PATH=C:\msys64\ucrt64\bin;C:\msys64\usr\bin;%PATH%"

if not exist ".build" mkdir ".build"

"C:\msys64\ucrt64\bin\g++.exe" "%~1" -o ".build\program.exe"

if errorlevel 1 exit /b 1

".build\program.exe" < "input.txt" > "output.txt"

if errorlevel 1 exit /b 1

git add -- "%~1"

if errorlevel 1 exit /b 1

git diff --cached --quiet -- "%~1"

if errorlevel 1 (
    git commit -m "Update DSA solution" -- "%~1"
    if errorlevel 1 exit /b 1
)

git pull --rebase origin main

if errorlevel 1 (
    echo.
    echo ERROR: Git pull failed. Please resolve the issue manually.
    exit /b 1
)

git push origin main

if errorlevel 1 (
    echo.
    echo ERROR: GitHub push failed.
    exit /b 1
)

echo.
echo DSA program executed and GitHub synced successfully!
exit /b 0