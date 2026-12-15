@echo off
setlocal
set "refresh=$ErrorActionPreference='Stop'; Add-Type -AssemblyName System.Windows.Forms"
set "refresh=%refresh%; $picker=New-Object System.Windows.Forms.FolderBrowserDialog; $picker.Description='Choose the folder where FullDex is installed'; $picker.ShowNewFolderButton=$false"
set "refresh=%refresh%; if ($picker.ShowDialog() -ne 'OK') { exit 0 }"
set "refresh=%refresh%; $kit=Join-Path $picker.SelectedPath 'ds\builder\tools\windows-kit'; $marker=Join-Path $kit 'fulldex-winkit.txt'"
set "refresh=%refresh%; if (!(Test-Path -LiteralPath $marker -PathType Leaf)) { throw 'No downloaded Windows builder kit was found in that FullDex folder.' }"
set "refresh=%refresh%; $backup='windows-kit-old-' + [Guid]::NewGuid().ToString('N').Substring(0,8); Rename-Item -LiteralPath $kit -NewName $backup"
set "refresh=%refresh%; Write-Host 'Builder cache backed up. Reopen FullDex and retry Put On This PC.'"
powershell.exe -NoProfile -STA -Command "%refresh%"
if errorlevel 1 echo Cache refresh failed. Close FullDex, then try again.
pause
