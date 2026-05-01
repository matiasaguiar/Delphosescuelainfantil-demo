$utf8NoBOM = New-Object System.Text.UTF8Encoding $false
$files = Get-ChildItem -Filter *.html

foreach ($file in $files) {
    $content = [System.IO.File]::ReadAllText($file.FullName)
    
    # Fix the encoding issues
    $content = $content -replace 'ImÃ¡genes', 'Imágenes'
    $content = $content -replace 'Imígenes', 'Imágenes'
    $content = $content -replace 'Â¡Ven a vernos!', '¡Ven a vernos!'
    
    # Ensure important: true is in tailwind config
    if ($content -contains 'tailwind.config = {') {
        if ($content -notcontains 'important: true') {
            $content = $content -replace 'tailwind.config = \{', 'tailwind.config = {`n            important: true,'
        }
    }
    
    # Standardize the navigation menu colors and effects if not already present
    # (Only if it's the old style menu)
    
    [System.IO.File]::WriteAllText($file.FullName, $content, $utf8NoBOM)
}
