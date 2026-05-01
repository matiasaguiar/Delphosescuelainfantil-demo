Get-ChildItem -Filter *.html | ForEach-Object {
    $bytes = [System.IO.File]::ReadAllBytes($_.FullName)
    $text = [System.Text.Encoding]::UTF8.GetString($bytes)
    
    $win1252 = [System.Text.Encoding]::GetEncoding(1252)
    $originalBytes = $win1252.GetBytes($text)
    $fixedText = [System.Text.Encoding]::UTF8.GetString($originalBytes)
    
    [System.IO.File]::WriteAllText($_.FullName, $fixedText, [System.Text.Encoding]::UTF8)
}
