@echo off

:: Check for admin privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

set "SCRIPT_DIR=%~dp0"
set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

echo create pioneersoftware folder on desktop

rem $desktop = [Environment]::GetFolderPath("Desktop")
rem Item -Path "$desktop\PioneerSoftware" -ItemType Directory -Force
rem powershell -NoProfile -ExecutionPolicy Bypass -Command "New-Item -Path ([Environment]::GetFolderPath('Desktop')) -Name "PioneerSoftware" -ItemType "Directory" -Force"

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

echo find serial number
rem $Drive = "C:"

rem Get-WmiObject -Query "ASSOCIATORS OF {Win32_LogicalDisk.DeviceID='$Drive'} WHERE AssocClass=Win32_LogicalDiskToPartition" | ForEach-Object {Get-WmiObject -Query "ASSOCIATORS OF {Win32_DiskPartition.DeviceID='$($_.DeviceID)'} WHERE AssocClass=Win32_DiskDriveToDiskPartition" } | Select-Object -ExpandProperty SerialNumber

rem remove trailing spaces
rem $Serial = Get-WmiObject -Query "ASSOCIATORS OF {Win32_LogicalDisk.DeviceID='$Drive'} WHERE AssocClass=Win32_LogicalDiskToPartition" | ForEach-Object {
    Get-WmiObject -Query "ASSOCIATORS OF {Win32_DiskPartition.DeviceID='$($_.DeviceID)'} WHERE AssocClass=Win32_DiskDriveToDiskPartition"
} | Select-Object -ExpandProperty SerialNumber

rem if ($Serial) { $Serial.Trim() }
