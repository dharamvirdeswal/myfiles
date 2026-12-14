@echo off
set "SCRIPT_DIR=%~dp0"
set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

echo shortcut to gpioneer.exe
set "TARGET=%SCRIPT_DIR%\gpioneer.exe"
set "WORKDIR=%SCRIPT_DIR%"
set "SHORTCUT=%USERPROFILE%\Desktop\My App.lnk"
set "SHORTCUT_NAME=PssGst.lnk"

echo let powershell find path of desktop
powershell -NoProfile -ExecutionPolicy Bypass -Command "$desktop=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -COM WScript.Shell).CreateShortcut((Join-Path $desktop '%SHORTCUT_NAME%')); $s.TargetPath='%TARGET%'; $s.WorkingDirectory='%WORKDIR%'; $s.Save()"

echo shortcut to reports folder
set "TARGET=%SCRIPT_DIR%\reports"
set "SHORTCUT=%USERPROFILE%\Desktop\PssGst Reports.lnk"
set "SHORTCUT_NAME=PssGst Reports.lnk"

powershell -NoProfile -ExecutionPolicy Bypass -Command "$desktop=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -COM WScript.Shell).CreateShortcut((Join-Path $desktop '%SHORTCUT_NAME%')); $s.TargetPath='%TARGET%'; $s.Save()"

echo shortcut to Einvoice pdf folder
set "TARGET=%SCRIPT_DIR%\Einvoice\Pdf"
set "SHORTCUT_NAME=Sales Bill PDF.lnk"

powershell -NoProfile -ExecutionPolicy Bypass -Command "$desktop=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -COM WScript.Shell).CreateShortcut((Join-Path $desktop '%SHORTCUT_NAME%')); $s.TargetPath='%TARGET%'; $s.Save()"

echo shortcut to excel folder
set "TARGET=%SCRIPT_DIR%\Excel"
set "SHORTCUT_NAME=PssGst Excel.lnk"

powershell -NoProfile -ExecutionPolicy Bypass -Command "$desktop=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -COM WScript.Shell).CreateShortcut((Join-Path $desktop '%SHORTCUT_NAME%')); $s.TargetPath='%TARGET%'; $s.Save()"

echo turn smart control app on or off (1 or 0)
PowerShell -Command "Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\CI\Policy" -Name "VerifiedAndReputablePolicyState" -Value 0"

echo set current path to exclusiom
PowerShell -Command "Add-MpPreference -ExclusionPath "%SCRIPT_DIR%""
