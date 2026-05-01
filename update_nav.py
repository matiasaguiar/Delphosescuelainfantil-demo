import os
import re

new_nav = """    <nav id="navbar" class="fixed w-full z-50 top-0 py-4 px-6 md:px-12 flex justify-between items-center text-dark bg-white/95 backdrop-blur-md shadow-sm transition-all">
        <a href="index.html" class="flex items-center gap-2">
            <div class="w-10 h-10 rounded-full bg-primary text-white flex items-center justify-center text-xl font-black">D</div>
            <span class="text-2xl font-extrabold tracking-tight text-primary">Delphos</span>
        </a>
        <div class="hidden xl:flex items-center space-x-4 font-bold text-sm">
            <a href="index.html" class="hover:text-primary transition-colors">Inicio</a>
            <a href="la_escuela.html" class="hover:text-primary transition-colors">La Escuela</a>
            <a href="instalaciones.html" class="hover:text-primary transition-colors">Instalaciones</a>
            <a href="actividades.html" class="hover:text-primary transition-colors">Actividades</a>
            <a href="imagenes.html" class="hover:text-primary transition-colors">Curso en Imágenes</a>
            <a href="cuentos.html" class="hover:text-primary transition-colors">Nuestros Cuentos</a>
            <a href="blog.html" class="hover:text-primary transition-colors">Blog</a>
            <a href="empresa.html" class="hover:text-primary transition-colors">La Empresa</a>
            <a href="contacto.html" class="hover:text-primary transition-colors">Contactar</a>
        </div>
        <div class="hidden xl:block">
            <a href="contacto.html" class="bg-primary hover:bg-primaryHover text-white px-6 py-2.5 rounded-full font-bold shadow-lg shadow-primary/30 transition-transform transform hover:-translate-y-1">Solicitar Visita</a>
        </div>
        <button id="mobile-menu-btn" class="xl:hidden text-2xl text-dark"><i class="fas fa-bars"></i></button>
    </nav>
    <div id="mobile-menu" class="fixed inset-0 bg-white z-40 flex flex-col justify-center items-center space-y-4 text-xl font-bold hidden opacity-0 transition-opacity duration-300">
        <button id="close-menu-btn" class="absolute top-6 right-6 text-3xl text-dark"><i class="fas fa-times"></i></button>
        <a href="index.html" class="hover:text-primary">Inicio</a>
        <a href="la_escuela.html" class="hover:text-primary">La Escuela</a>
        <a href="instalaciones.html" class="hover:text-primary">Instalaciones</a>
        <a href="actividades.html" class="hover:text-primary">Actividades</a>
        <a href="imagenes.html" class="hover:text-primary">Curso en Imágenes</a>
        <a href="cuentos.html" class="hover:text-primary">Nuestros Cuentos</a>
        <a href="blog.html" class="hover:text-primary">Blog</a>
        <a href="empresa.html" class="hover:text-primary">La Empresa</a>
        <a href="contacto.html" class="hover:text-primary">Contactar</a>
    </div>"""

# Regex to find everything from <nav id="navbar" to the end of the mobile menu div.
# We know the mobile menu div ends with </div> just before the next comment or header.
pattern = re.compile(r'<nav id="navbar".*?</nav>\s*<div id="mobile-menu".*?</div>', re.DOTALL)

for file in os.listdir('.'):
    if file.endswith('.html'):
        with open(file, 'r', encoding='utf-8') as f:
            content = f.read()
        
        # We need to make sure the regex works by testing it.
        new_content = pattern.sub(new_nav, content)
        
        with open(file, 'w', encoding='utf-8') as f:
            f.write(new_content)

print("Navbar updated in all HTML files.")
