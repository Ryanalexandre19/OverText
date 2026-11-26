#define MyAppName "OverText"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "OverText"
#define MyAppExeName "OverText.exe"

[Setup]
AppId={{B257DF97-63EC-4601-9BDD-51B661C37D9A}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\OverText
DefaultGroupName=OverText
OutputDir=installer-output
OutputBaseFilename=OverText-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
ArchitecturesInstallIn64BitMode=x64
UninstallDisplayIcon={app}\{#MyAppExeName}

[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[Tasks]
Name: "desktopicon"; Description: "Criar atalho na área de trabalho"; GroupDescription: "Atalhos:"; Flags: unchecked

[Files]
Source: "dist\OverText.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\OverText"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\OverText"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Abrir OverText"; Flags: postinstall nowait skipifsilent
