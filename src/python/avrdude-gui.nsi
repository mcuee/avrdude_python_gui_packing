!define APPNAME "AVRDUDE GUI"
!define VERSION "1.0"
!define COMPANY "AVRDUDE Project"
!define URL "https://github.com/avrdudeproject/avrdude"
!define EXENAME "avrdude-gui.exe"
;!define SOURCE_DIR "C:\work\avr\pyinstaller\avrdude-gui\src\python\dist\avrdude-gui"
; Use a relative path to target the local build context
!define SOURCE_DIR ".\dist\avrdude-gui"

; General Installer Settings
Name "${APPNAME}"
;OutFile "C:\work\avr\pyinstaller\avrdude-gui\src\python\avrdude-gui-nsis-setup.exe"
; Dynamically drop the installer setup exe into the current directory
OutFile ".\avrdude-gui-nsis-setup.exe"
InstallDir "$PROGRAMFILES64\${APPNAME}"
RequestExecutionLevel admin

Page directory
Page instfiles

UninstPage uninstConfirm
UninstPage instfiles

;--------------------------------
; Installer Core Execution Block
;--------------------------------
Section "Install Execution" SEC01
  ; 1. Output file mapping for the root launcher binary
  SetOutPath "$INSTDIR"
  File "${SOURCE_DIR}\${EXENAME}"

  ; 2. Copy the entire internal asset pool recursively into the sub-directory layout
  SetOutPath "$INSTDIR\_internal"
  File /r "${SOURCE_DIR}\_internal\*.*"

  ; 3. Write Registry Keys for the Windows App Uninstaller Window
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APPNAME}" "DisplayName" "${APPNAME}"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APPNAME}" "UninstallString" '"$INSTDIR\uninstall.exe"'
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APPNAME}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APPNAME}" "Publisher" "${COMPANY}"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APPNAME}" "URLInfoAbout" "${URL}"
  
  ; 4. Create Shortcuts
  CreateDirectory "$SMPROGRAMS\${APPNAME}"
  CreateShortcut "$SMPROGRAMS\${APPNAME}\${APPNAME}.lnk" "$INSTDIR\${EXENAME}"
  CreateShortcut "$SMPROGRAMS\${APPNAME}\Uninstall ${APPNAME}.lnk" "$INSTDIR\uninstall.exe"
  CreateShortcut "$DESKTOP\${APPNAME}.lnk" "$INSTDIR\${EXENAME}"

  ; 5. Generate the Uninstaller engine
  WriteUninstaller "$INSTDIR\uninstall.exe"
SectionEnd

;--------------------------------
; Uninstaller Cleanup Execution Block
;--------------------------------
Section "Uninstall"
  ; 1. Delete Shortcuts
  Delete "$DESKTOP\${APPNAME}.lnk"
  Delete "$SMPROGRAMS\${APPNAME}\${APPNAME}.lnk"
  Delete "$SMPROGRAMS\${APPNAME}\Uninstall ${APPNAME}.lnk"
  RMDir "$SMPROGRAMS\${APPNAME}"

  ; 2. Complete File System Removal (Deletes root binaries and recursive internal trees safely)
  Delete "$INSTDIR\${EXENAME}"
  Delete "$INSTDIR\uninstall.exe"
  RMDir /r "$INSTDIR\_internal"
  
  ; 3. Remove remaining base directories if fully empty
  RMDir "$INSTDIR"

  ; 4. Clear Registry Footprint
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APPNAME}"
SectionEnd