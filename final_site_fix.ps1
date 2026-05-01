$headerConfig = @"
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@500;600;700&family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
    <script>
        tailwind.config = {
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

$navHtml = @"
    <nav id="navbar"
        class="fixed w-full z-50 top-0 py-4 px-6 md:px-12 flex justify-between items-center text-dark bg-white/95 backdrop-blur-md shadow-sm transition-all border-b-4 border-playYellow">
        <a href="index.html" class="flex items-center gap-3">
            <img src="logo delphos.png" alt="Escuela Infantil Delphos"
                class="h-16 w-auto transform hover:rotate-6 transition-transform drop-shadow-md">
        </a>
        <div class="hidden xl:flex items-center space-x-4 font-bold text-sm">
            <a href="index.html"
                class="hover:text-playPink inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 hover:-rotate-3">Inicio</a>
            <a href="la_escuela.html"
                class="hover:text-playBlue inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 hover:rotate-3">La Escuela</a>
            <a href="instalaciones.html"
                class="hover:text-playGreen inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 hover:-rotate-3">Instalaciones</a>
            <a href="actividades.html"
                class="hover:text-playPurple inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 hover:rotate-3">Actividades</a>
            <a href="imagenes.html"
                class="hover:text-primary inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 hover:-rotate-3">Curso en Imágenes</a>
            <a href="cuentos.html"
                class="hover:text-playPink inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 hover:rotate-3">Nuestros Cuentos</a>
            <a href="blog.html"
                class="hover:text-playBlue inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 hover:rotate-3">Blog</a>
            <a href="empresa.html"
                class="hover:text-playGreen inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 hover:rotate-3">La Empresa</a>
            <a href="contacto.html"
                class="hover:text-playPurple inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 hover:rotate-3">Contactar</a>
        </div>
        <div class="hidden xl:block">
            <a href="contacto.html"
                class="bg-playYellow text-dark hover:bg-yellow-400 px-6 py-2.5 rounded-full font-bold shadow-lg shadow-playYellow/40 transition-transform transform hover:-translate-y-1 hover:scale-105 border-2 border-transparent hover:border-dark">
                ¡Ven a vernos!
            </a>
        </div>
        <button id="mobile-menu-btn" class="xl:hidden text-2xl text-dark"><i class="fas fa-bars"></i></button>
    </nav>
    <div id="mobile-menu"
        class="fixed inset-0 bg-white z-40 flex flex-col justify-center items-center space-y-4 text-xl font-bold hidden opacity-0 transition-opacity duration-300">
        <button id="close-menu-btn" class="absolute top-6 right-6 text-4xl text-playPink"><i
                class="fas fa-times"></i></button>
        <a href="index.html" class="hover:text-playPink">Inicio</a>
        <a href="la_escuela.html" class="hover:text-playBlue">La Escuela</a>
        <a href="instalaciones.html" class="hover:text-playGreen">Instalaciones</a>
        <a href="actividades.html" class="hover:text-playPurple">Actividades</a>
        <a href="imagenes.html" class="hover:text-primary">Curso en Imágenes</a>
        <a href="cuentos.html" class="hover:text-playPink">Nuestros Cuentos</a>
        <a href="blog.html" class="hover:text-playBlue">Blog</a>
        <a href="empresa.html" class="hover:text-playGreen">La Empresa</a>
        <a href="contacto.html" class="hover:text-playPurple">Contactar</a>
    </div>
"@

$utf8NoBOM = New-Object System.Text.UTF8Encoding $false

Get-ChildItem -Filter *.html | ForEach-Object {
    $content = [System.IO.File]::ReadAllText($_.FullName)
    
    # Replace tailwind config and fonts
    $content = $content -replace '(?s)<link href="https://fonts.googleapis.com/css2\?family=Nunito.*?>.*?<script>.*?tailwind.config = {.*?}.*?</script>', $headerConfig
    
    # Replace nav and mobile-menu
    $content = $content -replace '(?s)<nav id="navbar".*?</nav>\s*<div id="mobile-menu".*?</div>', $navHtml
    
    [System.IO.File]::WriteAllText($_.FullName, $content, $utf8NoBOM)
    Write-Host "Updated $($_.Name)"
}
