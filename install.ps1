# Naiwa Cursors - one-click install
# Usage: right-click -> Run with PowerShell, or: pwsh -File install.ps1
$dir = Join-Path $PSScriptRoot "cursors"
$map = [ordered]@{
    Arrow       = "Arrow.cur"
    Help        = "Help.cur"
    AppStarting = "AppStarting.cur"
    Wait        = "Wait.cur"
    Crosshair   = "Crosshair.cur"
    IBeam       = "IBeam.cur"
    NWPen       = "NWPen.cur"
    No          = "No.cur"
    SizeNS      = "SizeNS.cur"
    SizeWE      = "SizeWE.cur"
    SizeNWSE    = "SizeNWSE.cur"
    SizeNESW    = "SizeNESW.cur"
    SizeAll     = "SizeAll.cur"
    UpArrow     = "UpArrow.cur"
    Hand        = "Hand.cur"
    Pin         = "Pin.cur"
    Person      = "Person.cur"
}
$key = "HKCU:\Control Panel\Cursors"
if (-not (Test-Path $key)) { New-Item -Path $key -Force | Out-Null }
Set-ItemProperty -Path $key -Name "(default)" -Value "Naiwa"
Set-ItemProperty -Path $key -Name "Scheme Source" -Value 2 -Type DWord
foreach ($name in $map.Keys) {
    Set-ItemProperty -Path $key -Name $name -Value (Join-Path $dir $map[$name])
}
Add-Type -Namespace Naiwa -Name CursorRefresh -MemberDefinition @'
[DllImport("user32.dll", SetLastError = true)]
public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, IntPtr pvParam, uint fWinIni);
'@
[Naiwa.CursorRefresh]::SystemParametersInfo(0x57, 0, [IntPtr]::Zero, 2) | Out-Null
Write-Host "Naiwa cursors installed. Enjoy!" -ForegroundColor Yellow
