# Naiwa Cursors - restore Windows default cursors
$key = "HKCU:\Control Panel\Cursors"
$names = @("Arrow","Help","AppStarting","Wait","Crosshair","IBeam","NWPen","No",
           "SizeNS","SizeWE","SizeNWSE","SizeNESW","SizeAll","UpArrow","Hand","Pin","Person")
foreach ($n in $names) {
    if (Get-ItemProperty -Path $key -Name $n -ErrorAction SilentlyContinue) {
        Remove-ItemProperty -Path $key -Name $n
    }
}
Set-ItemProperty -Path $key -Name "(default)" -Value ""
Set-ItemProperty -Path $key -Name "Scheme Source" -Value 0 -Type DWord
Add-Type -Namespace Naiwa -Name CursorRestore -MemberDefinition @'
[DllImport("user32.dll", SetLastError = true)]
public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, IntPtr pvParam, uint fWinIni);
'@
[Naiwa.CursorRestore]::SystemParametersInfo(0x57, 0, [IntPtr]::Zero, 2) | Out-Null
Write-Host "Windows default cursors restored." -ForegroundColor Green
