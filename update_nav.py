import os
import re

files = [f for f in os.listdir('.') if f.endswith('.html')]

# Regex for the Home nav item
# Note: we use a flexible regex to capture variants.
# We match the entire <li> block.
nav_pattern = re.compile(
    r'(<li class="nav-item">\s*<a\s+class="nav-link(?P<active> active)?(?P<current> aria-current="page")?"\s+href="index\.html">Home</a>\s*</li>)',
    re.DOTALL | re.IGNORECASE
)

# Regex for Navbar Brand
brand_pattern = re.compile(r'(<a class="navbar-brand" href=")index\.html(">)', re.IGNORECASE)

for filename in files:
    try:
        with open(filename, 'r', encoding='utf-8') as f:
            content = f.read()

        new_content = content
        
        # 1. Update Navbar Menu
        match = nav_pattern.search(content)
        if match:
            original_block = match.group(0)
            
            is_home1 = filename.lower() == 'home1.html'
            is_home2 = filename.lower() == 'home2.html'
            
            # Determine classes
            h1_active = " active" if is_home1 else ""
            h1_aria = ' aria-current="page"' if is_home1 else ""
            
            h2_active = " active" if is_home2 else ""
            h2_aria = ' aria-current="page"' if is_home2 else ""
            
            # Replacement block
            # Tying to preserve indentation approximately (8 spaces usually)
            replacement = f"""<li class="nav-item">
                            <a class="nav-link{h1_active}"{h1_aria} href="home1.html">Home 1</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link{h2_active}"{h2_aria} href="home2.html">Home 2</a>
                        </li>"""
            
            new_content = new_content.replace(original_block, replacement)
            print(f"Updated Menu in {filename}")

        # 2. Update Brand Link (Logo)
        # Replace href="index.html" with href="home1.html" in brand
        new_content = brand_pattern.sub(r'\1home1.html\2', new_content)
        
        if new_content != content:
            with open(filename, 'w', encoding='utf-8') as f:
                f.write(new_content)
            print(f"Updates saved to {filename}")
        else:
            print(f"No changes needed for {filename}")
            
    except Exception as e:
        print(f"Error processing {filename}: {e}")
