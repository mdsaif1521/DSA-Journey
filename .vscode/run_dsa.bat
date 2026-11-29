@echo off
set "PATH=C:\msys64\ucrt64\bin;C:\msys64\usr\bin;%PATH%"

if not exist ".build" mkdir ".build"

echo.
echo ===== COMPILING =====

"C:\msys64\ucrt64\bin\g++.exe" "%~1" -o ".build\program.exe"

if errorlevel 1 exit /b 1

echo.
echo ===== RUNNING =====

".build\program.exe" < "input.txt" > "output.txt"

if errorlevel 1 exit /b 1

echo.
echo ===== PULLING LATEST CHANGES =====

git pull --rebase origin main

if errorlevel 1 (
    echo ERROR: Pull failed. Manual conflict resolution required.
    exit /b 1
)

echo.
echo ===== STAGING CHANGES =====

git add -A

if errorlevel 1 exit /b 1

echo.
echo ===== COMMITTING =====

git diff --cached --quiet

if errorlevel 1 (
    git commit -m "Update DSA solution"
    if errorlevel 1 exit /b 1
) else (
    echo No new changes to commit.
)

echo.
echo ===== PUSHING TO GITHUB =====

git push origin main

if errorlevel 1 (
    echo ERROR: Push failed.
    exit /b 1
)

echo.
echo =================================
echo SUCCESS! DSA AND GITHUB SYNCED!
echo =================================

exit /b 0