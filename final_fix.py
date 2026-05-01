import os

def fix_file(filepath):
    with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
    
    # Fix encoding
    content = content.replace('ImÃ¡genes', 'Imágenes')
    content = content.replace('Imígenes', 'Imágenes')
    content = content.replace('Â¡Ven a vernos!', '¡Ven a vernos!')
    
    # Fix tailwind config
    if 'tailwind.config = {' in content and 'important: true' not in content:
        content = content.replace('tailwind.config = {', 'tailwind.config = {\n            important: true,')
    
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(content)

for filename in os.listdir('.'):
    if filename.endswith('.html'):
        fix_file(filename)
        print(f"Fixed {filename}")
