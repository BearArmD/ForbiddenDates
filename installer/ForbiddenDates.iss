; ForbiddenDates -- Inno Setup script
; Forbidden Cheese Development
; Drive-agnostic: every source is relative to THIS .iss folder via {#SourcePath}.
; Per-user install, no UAC.
; 1. Run build_exe.bat (makes dist\ForbiddenDates).   2. Compile: Build menu -> Compile (Ctrl+F9).
; The finished Setup file lands in the Output folder.

#define MyAppName "ForbiddenDates"
#define MyAppVersion "0.8.6"
#define MyAppPublisher "Forbidden Cheese Development"
#define MyAppURL "https://github.com/BearArmD/ForbiddenDates"
#define MyAppExeName "ForbiddenDates.exe"
#define MyAppBuild SourcePath + "dist\ForbiddenDates\"

; Stop here if the program was never built, or is from an older version.
#if !FileExists(MyAppBuild + MyAppExeName)
  #error Run build_exe.bat first, then Compile again.
#endif
#if GetStringFileInfo(MyAppBuild + MyAppExeName, "ProductVersion") != MyAppVersion
  #error The built program is a different version. Run build_exe.bat again, then Compile again.
#endif

[Setup]
; Never change AppId: it is how an update finds the installed copy.
AppId={{FC-DATES-V1-2026}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
VersionInfoVersion={#MyAppVersion}
DefaultDirName={autopf}\ForbiddenDates
DefaultGroupName=Forbidden Cheese Development
DisableDirPage=no
DisableProgramGroupPage=yes
OutputDir={#SourcePath}Output
OutputBaseFilename=ForbiddenDates_Setup_v{#StringChange(MyAppVersion, ".", "_")}
SetupIconFile={#SourcePath}ForbiddenDates.ico
UninstallDisplayIcon={app}\ForbiddenDates.ico
UninstallDisplayName={#MyAppName}
Compression=lzma
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
; The app holds this while it is open, so Setup asks to close it first.
AppMutex=ForbiddenDatesIsOpen

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"
Name: "startup"; Description: "Open ForbiddenDates when Windows starts"; GroupDescription: "Start with Windows:"

[Files]
Source: "{#SourcePath}dist\ForbiddenDates\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#SourcePath}ForbiddenDates.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\ForbiddenDates";           Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\ForbiddenDates.ico"
Name: "{group}\Uninstall ForbiddenDates"; Filename: "{uninstallexe}"
Name: "{userdesktop}\ForbiddenDates";     Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon; IconFilename: "{app}\ForbiddenDates.ico"
Name: "{userstartup}\ForbiddenDates";     Filename: "{app}\{#MyAppExeName}"; Tasks: startup; IconFilename: "{app}\ForbiddenDates.ico"

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#MyAppName}}"; Flags: nowait postinstall skipifsilent

; Calendars, checkmarks and colors live in %APPDATA%\ForbiddenDates.
; Updating or uninstalling never touches them.
