$files = Get-ChildItem -Filter *.html

foreach ($file in $files) {
    # Skip index.html since it has a completely custom design now
    if ($file.Name -eq "index.html") { continue }
    
    $content = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)

    # 1. Update colors
    $content = $content -replace "colors: \{ primary: '#FF8A00', primaryHover: '#E57C00', secondary: '#00A896'", "colors: { primary: '#00A896', primaryHover: '#008577', secondary: '#FF8A00'"
    
    # 2. Update navbar logo
    $oldNavLogo = '<div class="w-10 h-10 rounded-full bg-primary text-white flex items-center justify-center text-xl font-black">D</div>\s*<span class="text-2xl font-extrabold tracking-tight text-primary">Delphos</span>'
    $newNavLogo = '<img src="logo delphos.png" alt="Escuela Infantil Delphos" class="h-12 w-auto drop-shadow-md hover:scale-105 transition-transform">'
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, $oldNavLogo, $newNavLogo)

    # 3. Update footer logo
    $oldFooterLogo = '<div class="w-8 h-8 rounded-full bg-primary text-white flex items-center justify-center font-black">D</div>\s*<span class="text-xl font-bold">Delphos</span>'
    $newFooterLogo = '<img src="logo delphos.png" alt="Delphos" class="h-10 w-auto brightness-0 invert opacity-80 hover:opacity-100 transition-opacity">'
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, $oldFooterLogo, $newFooterLogo)

    # 4. Update links ONLY in empresa.html
    if ($file.Name -eq "empresa.html") {
        # Psicologia
        $content = $content -replace 'href="servicios\.html".*?>\s*<div class="w-16 h-16 bg-blue-100', 'href="empresa_psicologia.html" class="group block bg-light rounded-3xl p-8 shadow-sm hover:shadow-xl transition-all duration-300 hover:-translate-y-2 cursor-pointer" data-aos="fade-up">
                    <div class="w-16 h-16 bg-blue-100'
        # Logopedia
        $content = $content -replace 'href="servicios\.html".*?>\s*<div class="w-16 h-16 bg-green-100', 'href="empresa_logopedia.html" class="group block bg-light rounded-3xl p-8 shadow-sm hover:shadow-xl transition-all duration-300 hover:-translate-y-2 cursor-pointer" data-aos="fade-up" data-aos-delay="100">
                    <div class="w-16 h-16 bg-green-100'
        # Fisioterapia
        $content = $content -replace 'href="servicios\.html".*?>\s*<div class="w-16 h-16 bg-purple-100', 'href="empresa_fisioterapia.html" class="group block bg-light rounded-3xl p-8 shadow-sm hover:shadow-xl transition-all duration-300 hover:-translate-y-2 cursor-pointer" data-aos="fade-up" data-aos-delay="200">
                    <div class="w-16 h-16 bg-purple-100'
        # Servicios
        $content = $content -replace 'href="servicios\.html".*?>\s*<div class="w-16 h-16 bg-secondary', 'href="empresa_psicopedagogia.html" class="group block bg-light rounded-3xl p-8 shadow-sm hover:shadow-xl transition-all duration-300 hover:-translate-y-2 cursor-pointer" data-aos="fade-up">
                    <div class="w-16 h-16 bg-secondary'
    }

    [System.IO.File]::WriteAllText($file.FullName, $content, [System.Text.Encoding]::UTF8)
}
Write-Host "Updated all files!"
