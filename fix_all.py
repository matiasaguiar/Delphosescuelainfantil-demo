import os
import re

header_config = """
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
"""

def get_nav_html(active_page):
    links = [
        ('index.html', 'Inicio', 'playPink'),
        ('la_escuela.html', 'La Escuela', 'playBlue'),
        ('instalaciones.html', 'Instalaciones', 'playGreen'),
        ('actividades.html', 'Actividades', 'playPurple'),
        ('imagenes.html', 'Curso en Imágenes', 'primary'),
        ('cuentos.html', 'Nuestros Cuentos', 'playPink'),
        ('blog.html', 'Blog', 'playBlue'),
        ('empresa.html', 'La Empresa', 'playGreen'),
        ('contacto.html', 'Contactar', 'playPurple')
    ]
    
    nav_links_html = ""
    for href, text, color in links:
        is_active = href == active_page
        color_class = f"text-{color}" if is_active else f"hover:text-{color}"
        rotation = "hover:rotate-3" if links.index((href, text, color)) % 2 == 0 else "hover:-rotate-3"
        nav_links_html += f'            <a href="{href}" class="{color_class} inline-block transition-all duration-300 hover:-translate-y-1 hover:scale-110 {rotation}">{text}</a>\n'
    
    mobile_links_html = ""
    for href, text, color in links:
        mobile_links_html += f'        <a href="{href}" class="hover:text-{color}">{text}</a>\n'

    return f"""
    <nav id="navbar"
        class="fixed w-full z-50 top-0 py-4 px-6 md:px-12 flex justify-between items-center text-dark bg-white/95 backdrop-blur-md shadow-sm transition-all border-b-4 border-playYellow">
        <a href="index.html" class="flex items-center gap-3">
            <img src="logo delphos.png" alt="Escuela Infantil Delphos"
                class="h-16 w-auto transform hover:rotate-6 transition-transform drop-shadow-md">
        </a>
        <div class="hidden xl:flex items-center space-x-4 font-bold text-sm">
{nav_links_html}        </div>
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
{mobile_links_html}    </div>
"""

html_files = [f for f in os.listdir('.') if f.endswith('.html')]

for filename in html_files:
    try:
        with open(filename, 'r', encoding='utf-8') as f:
            content = f.read()
    except UnicodeDecodeError:
        with open(filename, 'r', encoding='latin-1') as f:
            content = f.read()
            
    # Update header/tailwind
    content = re.sub(r'(?s)<link href="https://fonts.googleapis.com/css2\?family=(Nunito|Fredoka).*?>.*?<script>.*?tailwind.config = {.*?}.*?</script>', header_config.strip(), content)
    
    # Update nav
    nav_replacement = get_nav_html(filename).strip()
    content = re.sub(r'(?s)<nav id="navbar".*?</nav>\s*<div id="mobile-menu".*?</div>', nav_replacement, content)
    
    # Fix common encoding issues
    content = content.replace('ImÃ¡genes', 'Imágenes')
    content = content.replace('Â¡Ven a vernos!', '¡Ven a vernos!')
    content = content.replace('ImÃ\x83\x12genes', 'Imágenes') # handle double encoding if any
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(content)
    print(f"Fixed {filename}")
