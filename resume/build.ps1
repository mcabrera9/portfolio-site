# Turns resume/resume.html into site/resume.pdf using Microsoft Edge.
# Needs an internet connection the first time, to load the fonts.
$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$source = ([uri](Join-Path $PSScriptRoot 'resume.html')).AbsoluteUri
$pdf = Join-Path (Split-Path $PSScriptRoot) 'site\resume.pdf'
$userData = Join-Path $env:TEMP 'resume-build-edge'
$started = Get-Date
Start-Process $edge -Wait -ArgumentList '--headless', '--disable-gpu', '--no-pdf-header-footer', '--virtual-time-budget=10000', "--user-data-dir=`"$userData`"", "--print-to-pdf=`"$pdf`"", "`"$source`""
if ((Get-Item $pdf).LastWriteTime -lt $started) { Write-Error 'The PDF was not created.'; exit 1 }
Write-Output "Created $pdf"
