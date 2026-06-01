$r = Invoke-WebRequest -Uri 'https://api.github.com/repos/durdana3105/peer-learning/issues?state=all&per_page=100' -Headers @{'Accept'='application/vnd.github.v3+json'}
$issues = $r.Content | ConvertFrom-Json
foreach ($i in $issues) {
    Write-Output "$($i.number): $($i.title)"
}
