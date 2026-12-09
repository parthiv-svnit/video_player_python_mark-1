; -- setup.iss --
; This script generates the isolated installer for your MX Player clone.

[Setup]
; AppId uniquely identifies this application so updates overwrite correctly.
AppId={{MX-PLAYER-DESKTOP-APP-001}
AppName=MX Player Desktop
AppVersion=1.0
AppPublisher=Parthiv Dave
AppPublisherURL=https://github.com/parthiv-svnit
AppSupportURL=https://linkedin.com/in/parthiv-dave
DefaultDirName={autopf}\MX Player
DefaultGroupName=MX Player
; The installer will be named "mx player.exe"
OutputBaseFilename=mx player
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=admin
ChangesAssociations=yes
; Makes the app icon show up in Windows "Add/Remove Programs"
UninstallDisplayIcon={app}\MXPlayer.exe
SetupIconFile=icon.ico 

[Files]
; Copies everything PyInstaller created into the isolated Program Files directory.
Source: "dist\MXPlayer\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\MX Player"; Filename: "{app}\MXPlayer.exe"; 
Name: "{autodesktop}\MX Player"; Filename: "{app}\MXPlayer.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop icon"; GroupDescription: "Additional icons:"

[Registry]
; Associate common video formats with the app
Root: HKCR; Subkey: ".mp4"; ValueType: string; ValueName: ""; ValueData: "MXPlayerFile"; Flags: uninsdeletevalue
Root: HKCR; Subkey: ".mkv"; ValueType: string; ValueName: ""; ValueData: "MXPlayerFile"; Flags: uninsdeletevalue
Root: HKCR; Subkey: ".avi"; ValueType: string; ValueName: ""; ValueData: "MXPlayerFile"; Flags: uninsdeletevalue
Root: HKCR; Subkey: ".webm"; ValueType: string; ValueName: ""; ValueData: "MXPlayerFile"; Flags: uninsdeletevalue
Root: HKCR; Subkey: "MXPlayerFile"; ValueType: string; ValueName: ""; ValueData: "Media File"; Flags: uninsdeletekey
Root: HKCR; Subkey: "MXPlayerFile\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\MXPlayer.exe,0"
Root: HKCR; Subkey: "MXPlayerFile\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\MXPlayer.exe"" ""%1"""

[Run]
Filename: "{app}\MXPlayer.exe"; Description: "Launch MX Player"; Flags: nowait postinstall skipifsilent