$stages = @(
  @{name='stage-1'; weight=5},
  @{name='stage-2'; weight=10},
  @{name='stage-3'; weight=15},
  @{name='stage-4'; weight=30}
)

$outFile = "./canary-results.csv"
"stage,weight,requests,v1_count,v2_count,timestamp" | Out-File $outFile -Encoding utf8

foreach ($s in $stages) {
  Write-Host "Setting canary weight to $($s.weight)"
  .\set-canary-weight.ps1 -Weight $s.weight
  Start-Sleep -Seconds 5
  $hits = .\test-canary.ps1 -Requests 200
  $line = "{0},{1},{2},{3},{4},{5}" -f $s.name, $s.weight, 200, $hits.v1, $hits.v2, (Get-Date -Format o)
  $line | Out-File $outFile -Append -Encoding utf8
  Write-Host "Recorded: $line"
}

Write-Host "Run completed. Results saved to $outFile"
