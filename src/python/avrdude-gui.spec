# -*- mode: python ; coding: utf-8 -*-

block_cipher = None

a = Analysis(
    ['adgui.py'],  # Target the core GUI script as the direct native application launcher
    pathex=[
        '../../build/src',  # Allows PyInstaller to resolve 'import swig_avrdude'
        '.'                 # Resolves local sibling module imports inside src/python
    ],
    binaries=[
        ('../../build/src/_swig_avrdude.pyd', '.'),
        ('../../build/src/avrdude.exe', '.')
    ],
	datas=[
        ('../../build/src/swig_avrdude.py', '.'),
        ('../../build/src/avrdude.conf', '.'),
        ('../../build/src/windows.rc', '.'),
        
        # Explicitly target the current directory for the UI files
        ('./*.ui', '_internal'),
        ('./*.ui', '.')  # Double-map to root just in case
    ],
    hiddenimports=[
        'swig_avrdude'      # Forces explicit tracking of the compiled SWIG C-extension layer
    ],
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    
    # Aggressively exclude massive, unused PySide6 subsystems to minimize payload bloat
    excludes=[
        'PySide6.QtWebEngineCore',
        'PySide6.QtWebEngineWidgets',
        'PySide6.Qt3DCore',
        'PySide6.QtQuick',
        'PySide6.QtMultimedia',
        'PySide6.QtMultimediaWidgets',
        'PySide6.QtDesigner'
    ],
    win_no_prefer_redirects=False,
    win_private_assemblies=False,
    cipher=block_cipher,
    noarchive=False,
)

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

exe = EXE(
    pyz,
    a.scripts,
    [],
    exclude_binaries=True,
    name='avrdude-gui', # Output binary name
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    console=True,      # Set to False to act as --windowed (completely suppresses the flashing background CMD shell)
    disable_windowed_traceback=False,
    argv_emulation=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
)

coll = COLLECT(
    exe,
    a.binaries,
    a.zipfiles,
    a.datas,
    strip=False,
    upx=True,
    upx_exclude=[],
    name='avrdude-gui',  # Generates the target directory structure inside dist/
)