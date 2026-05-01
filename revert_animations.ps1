$navOld = @"
    <nav id="navbar"
        class="fixed w-full z-50 top-0 py-4 px-6 md:px-12 flex justify-between items-center text-dark bg-white/95 backdrop-blur-md shadow-sm transition-all border-b-4 border-playYellow">
        <a href="index.html" class="flex items-center gap-3">
            <img src="logo delphos.png" alt="Escuela Infantil Delphos"
                class="h-16 w-auto transform hover:rotate-6 transition-transform drop-shadow-md">
        </a>
"@

Get-ChildItem -Filter *.html | ForEach-Object {
    $content = Get-Content $_.FullName -Raw -Encoding UTF8
    
    # Remove CSS
    $content = $content -replace '(?s)\s+/\* Interactive icons animations \*/.*?@keyframes icon-pop \{.*?\}', ''
    
    # Revert Nav
    $content = $content -replace '(?s)<nav id="navbar".*?<!-- Playful Interactive Icons -->.*?</div>\s+</div>', $navOld
    
    # Remove JS function
    $content = $content -replace '(?s)\s+function animateIcon\(btn, type\)\s+\{.*?\}', ''
    
    $content | Set-Content $_.FullName -Encoding UTF8
    Write-Host "Reverted $($_.Name)"
}
