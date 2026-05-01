$headerConfig = @"
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@500;600;700&family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
    <script>
        tailwind.config = {
            important: true,
            theme: {
                extend: {
                    colors: {
                        primary: '#00A896',
                        primaryHover: '#008577',
                        secondary: '#FF8A00',
                        dark: '#023047',
                        light: '#F8F9FA',
                        playPink: '#FF6B6B',
                        playYellow: '#FFD93D',
                        playBlue: '#4D96FF',
                        playGreen: '#6BCB77',
                        playPurple: '#9D4EDD'
                    },
                    fontFamily: {
                        sans: ['Nunito', 'sans-serif'],
                        display: ['Fredoka', 'sans-serif']
                    }
                }
            }
        }
    </script>
"@

$utf8NoBOM = New-Object System.Text.UTF8Encoding $false

function Get-NavHtml($activePage) {
    $imgText = "Curso en Im" + [char]0xED + "genes"
    $venAVernos = [char]0x00A1 + "Ven a vernos!"
    
    $links = @(
        @('index.html', 'Inicio', 'playPink'),
        @('la_escuela.html', 'La Escuela', 'playBlue'),
        @('instalaciones.html', 'Instalaciones', 'playGreen'),
        @('actividades.html', 'Actividades', 'playPurple'),
        @('imagenes.html', $imgText, 'primary'),
        @('cuentos.html', 'Nuestros Cuentos', 'playPink'),
        @('blog.html', 'Blog', 'playBlue'),
        @('empresa.html', 'La Empresa', 'playGreen'),
        @('contacto.html', 'Contactar', 'playPurple')
    )
    
    $navLinksHtml = ""
    for ($i = 0; $i -lt $links.Count; $i++) {
        $href = $links[$i][0]
        $text = $links[$i][1]
        $color = $links[$i][2]
        
        $isActive = ($href -eq $activePage)
        $colorClass = if ($isActive) { "text-$color" } else { "hover:text-$color" }
        $rotation = if ($i % 2 -eq 0) { "hover:rotate-3" } else { "hover:-rotate-3" }
        
        $navLinksHtml += "            <a href=`"$href`" class=`"$colorClass inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 $rotation`">$text</a>`n"
    }
    
    $mobileLinksHtml = ""
    foreach ($link in $links) {
        $href = $link[0]
        $text = $link[1]
        $color = $link[2]
        $mobileLinksHtml += "        <a href=`"$href`" class=`"hover:text-$color`">$text</a>`n"
    }

    return @"
    <nav id="navbar"
        class="fixed w-full z-50 top-0 py-4 px-6 md:px-12 flex justify-between items-center text-dark bg-white/95 backdrop-blur-md shadow-sm transition-all border-b-4 border-playYellow">
        <a href="index.html" class="flex items-center gap-3">
            <img src="logo delphos.png" alt="Escuela Infantil Delphos"
                class="h-16 w-auto transform hover:rotate-6 transition-transform drop-shadow-md">
        </a>
        <div class="hidden xl:flex items-center space-x-4 font-bold text-sm">
$navLinksHtml        </div>
        <div class="hidden xl:block">
            <a href="contacto.html"
                class="bg-playYellow text-dark hover:bg-yellow-400 px-6 py-2.5 rounded-full font-bold shadow-lg shadow-playYellow/40 transition-transform transform hover:-translate-y-1 hover:scale-105 border-2 border-transparent hover:border-dark">
                $venAVernos
            </a>
        </div>
        <button id="mobile-menu-btn" class="xl:hidden text-2xl text-dark"><i class="fas fa-bars"></i></button>
    </nav>
    <div id="mobile-menu"
        class="fixed inset-0 bg-white z-40 flex flex-col justify-center items-center space-y-4 text-xl font-bold hidden opacity-0 transition-opacity duration-300">
        <button id="close-menu-btn" class="absolute top-6 right-6 text-4xl text-playPink"><i
                class="fas fa-times"></i></button>
$mobileLinksHtml    </div>
"@
}

Get-ChildItem -Filter *.html | ForEach-Object {
    $filename = $_.Name
    $content = [System.IO.File]::ReadAllText($_.FullName)
    
    # Update header/tailwind config (matches both old and new)
    $content = $content -replace '(?s)<link href="https://fonts.googleapis.com/css2\?family=(Nunito|Fredoka).*?>.*?<script>.*?tailwind.config = {.*?}.*?</script>', $headerConfig
    
    # Update nav
    $navReplacement = Get-NavHtml $filename
    $content = $content -replace '(?s)<nav id="navbar".*?</nav>\s*<div id="mobile-menu".*?</div>', $navReplacement
    
    # Fix encoding
    $content = $content -replace 'ImÃ\x83\x12genes', 'Imágenes'
    $content = $content -replace 'ImÃ¡genes', 'Imágenes'
    $content = $content -replace 'Imígenes', 'Imágenes'
    $content = $content -replace 'Â¡Ven a vernos!', '¡Ven a vernos!'
    
    [System.IO.File]::WriteAllText($_.FullName, $content, $utf8NoBOM)
    Write-Host "Updated $filename"
}
