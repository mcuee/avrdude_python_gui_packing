#define MyAppName "AVRDUDE GUI"
#define MyAppVersion "1.0"
#define MyAppPublisher "AVRDUDE Project"
#define MyAppURL "https://github.com/avrdudeproject/avrdude"
#define MyAppExeName "avrdude-gui.exe"
;#define MyBuildSource "C:\work\avr\pyinstaller\avrdude-gui\src\python\dist\avrdude-gui"
; Use a relative path from where the .iss file lives to the dist folder
#define MyBuildSource ".\dist\avrdude-gui"

[Setup]
; NOTE: The value of AppId uniquely identifies this application.
; Do not use the same AppId value in installers for other applications.
AppId={{A9B3C8D7-E4F1-4D2A-9876-543210ABCDEF}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={autopf}\{#MyAppName}
DisableProgramGroupPage=yes
; Place the output setup installer file back into your python workspace
;OutputDir=C:\work\avr\pyinstaller\avrdude-gui\src\python
; Dynamically output the final installer into the current directory
OutputDir=.\
OutputBaseFilename=avrdude-gui-windows-setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; 1. Main Executable launcher targeting the root installation path
Source: "{#MyBuildSource}\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion

; 2. The entire _internal directory structure (wildcard captures modules, DLLs, and layouts)
Source: "{#MyBuildSource}\_internal\*"; DestDir: "{app}\_internal"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent