@echo off
REM Builds dist\BanglaPGx.exe  (needs Python 3.11/3.12 + Node 18+ on PATH)
setlocal
cd /d "%~dp0"
echo [1/3] Building frontend...
cd frontend && call npm install --no-audit --no-fund && call npm run build || goto :fail
cd ..
echo [2/3] Installing Python build deps...
python -m venv .buildenv || goto :fail
call .buildenv\Scripts\activate.bat
pip install -r desktop\requirements-desktop.txt || goto :fail
echo [3/3] Packaging .exe...
pyinstaller --noconfirm --clean desktop\banglapgx.spec || goto :fail
echo.
echo DONE: dist\BanglaPGx.exe  (double-click to run)
exit /b 0
:fail
echo BUILD FAILED
exit /b 1
