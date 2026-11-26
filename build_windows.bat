@echo off
setlocal
cd /d "%~dp0"
py -3 -m venv .venv
call .venv\Scripts\activate.bat
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
pyinstaller --noconfirm --clean --onefile --windowed --name OverText --collect-all PySide6 main.py
echo.
echo Executavel criado em dist\OverText.exe
echo Para criar instalador, instale Inno Setup 6 e abra installer.iss.
pause
