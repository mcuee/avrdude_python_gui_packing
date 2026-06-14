# avrdude_python_gui_packing
pyinstaller for avrdude Python GUI

Step to build the installer.

1) Build avrdude from git repo using VS 2022 or VS 2026 under Windows 11 x64 or ARM64
2) Collect the necessary files and replace the files in the `bin/src` directory: `_swig_avrdude.pyd  avrdude.conf  avrdude.exe  avrdude-gui.bat  swig_avrdude.py  windows.rc`
3) Create the Python Virtual environment with the name venv under the `src/python` directory, add PySide6 and Pyinstaller using pip.
4) Activate the venv virtual environment
5) Use Pyinstaller to geenerate the packaged avrdude Python GUI for Windows
6) Use Inno Setup or NSIS to create the installer

Example run log inside src/python directory using PowerShell.
```
  gcm python.exe
  C:\Python314\python.exe -m venv venv
  .\venv\Scripts\Activate.ps1
  python -m pip install --upgrade pip
  python -m pip install PySide6 pyinstaller
  pyinstaller.exe .\avrdude-gui.spec
```

After that, you can use Inno Setup Compiler or NSIS Installer to create the single exe installer.
