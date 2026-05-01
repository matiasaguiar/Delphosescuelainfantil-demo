import os
import re

css_to_add = """
        /* Interactive icons animations */
        .interactive-icon {
            transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }
        .interactive-icon:hover {
            transform: scale(1.3) rotate(10deg);
        }
        .icon-click-shake {
            animation: icon-shake 0.5s ease-in-out;
        }
        .icon-click-pop {
            animation: icon-pop 0.5s ease-out;
        }
        @keyframes icon-shake {
            0%, 100% { transform: scale(1.3) rotate(10deg); }
            25% { transform: scale(1.3) rotate(-15deg); }
            75% { transform: scale(1.3) rotate(20deg); }
        }
        @keyframes icon-pop {
            0% { transform: scale(1.3); }
            50% { transform: scale(1.8); filter: brightness(1.2); }
            100% { transform: scale(1.3); }
        }
"""

nav_old = r'<nav id="navbar"\s+class="fixed w-full z-50 top-0 py-4 px-6 md:px-12 flex justify-between items-center text-dark bg-white/95 backdrop-blur-md shadow-sm transition-all border-b-4 border-playYellow">\s+<a href="index.html" class="flex items-center gap-3">\s+<img src="logo delphos.png" alt="Escuela Infantil Delphos"\s+class="h-16 w-auto transform hover:rotate-6 transition-transform drop-shadow-md">\s+</a>'

nav_new = """    <nav id="navbar"
        class="fixed w-full z-50 top-0 py-4 px-6 md:px-12 flex justify-between items-center text-dark bg-white/95 backdrop-blur-md shadow-sm transition-all border-b-4 border-playYellow">
        <div class="flex items-center gap-6">
            <a href="index.html" class="flex items-center gap-3">
                <img src="logo delphos.png" alt="Escuela Infantil Delphos"
                    class="h-16 w-auto transform hover:rotate-6 transition-transform drop-shadow-md">
            </a>
            
            <!-- Playful Interactive Icons -->
            <div class="hidden lg:flex items-center gap-5 border-l-2 border-gray-100 pl-6">
                <button onclick="animateIcon(this, 'pop')" class="interactive-icon text-gray-300 hover:text-playPink focus:outline-none">
                    <i class="fas fa-heart text-2xl"></i>
                </button>
                <button onclick="animateIcon(this, 'shake')" class="interactive-icon text-gray-300 hover:text-playYellow focus:outline-none">
                    <i class="fas fa-star text-2xl"></i>
                </button>
                <button onclick="animateIcon(this, 'pop')" class="interactive-icon text-gray-300 hover:text-playBlue focus:outline-none">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg" class="w-6 h-6">
                        <path d="M9 4H5V20H9M15 4H19V20H15" stroke="currentColor" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/>
                    </svg>
                </button>
            </div>
        </div>"""

js_to_add = """        function animateIcon(btn, type) {
            const className = type === 'pop' ? 'icon-click-pop' : 'icon-click-shake';
            btn.classList.add(className);
            setTimeout(() => btn.classList.remove(className), 500);
            if (window.navigator.vibrate) window.navigator.vibrate(10);
        }

"""

def process_file(filepath):
    with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
    
    if 'animateIcon' in content:
        return # Already processed
    
    # Add CSS
    content = content.replace('    </style>', css_to_add + '    </style>')
    
    # Add Nav
    content = re.sub(nav_old, nav_new, content, flags=re.DOTALL)
    
    # Add JS
    content = content.replace('        AOS.init(', js_to_add + '        AOS.init(')
    
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(content)

for filename in os.listdir('.'):
    if filename.endswith('.html'):
        process_file(filename)
        print(f"Processed {filename}")
