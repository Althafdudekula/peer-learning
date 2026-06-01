$content = Get-Content 'C:\Users\altha\.gemini\antigravity-ide\brain\4bdf0339-515b-4762-965e-6f300037c470\.system_generated\steps\131\content.md' -Raw
$matches = [regex]::Matches($content, '"number":(\d+),"title":"([^"]+)"')
foreach ($m in $matches) {
    $num = $m.Groups[1].Value
    $title = $m.Groups[2].Value
    if (-not ($title -like "*gssoc*" -or $title -like "*label*")) {
        Write-Output "#$num $title"
    }
}
