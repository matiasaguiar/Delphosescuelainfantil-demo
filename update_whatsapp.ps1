Get-ChildItem -Filter *.html | ForEach-Object {
    $content = Get-Content $_.FullName -Raw -Encoding UTF8
    $newContent = $content -replace "34914086309", "34666393990"
    $newContent | Set-Content $_.FullName -Encoding UTF8
    Write-Host "Updated $($_.Name)"
}
