param(
    [int]$Requests = 200,
    [string]$Url = "http://localhost:8080/",
    [string]$HostHeader = "canary.local",
    [int]$DelayMs = 10
)

Write-Host "Enviando $Requests peticiones a $Url con Host: $HostHeader"
$v1 = 0
$v2 = 0

for ($i=1; $i -le $Requests; $i++) {
    try {
        $resp = Invoke-WebRequest -Uri $Url -UseBasicParsing -ErrorAction Stop -Headers @{ Host = $HostHeader }
        $body = $resp.Content
        if ($body -match "v1" -or $body -match "Versión 1" ) { $v1++ }
        elseif ($body -match "v2" -or $body -match "Versión 2" ) { $v2++ }
        else { }
    } catch {
        Write-Host "Request $i failed: $($_.Exception.Message)"
    }
    Start-Sleep -Milliseconds $DelayMs
}

Write-Host "Resultados: v1=$v1 ; v2=$v2"