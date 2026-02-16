$files = Get-ChildItem -Path . -Filter *.html

foreach ($file in $files) {
    $content = Get-Content -Path $file.FullName -Raw
    
    $isHome1 = $file.Name -eq "home1.html"
    $isHome2 = $file.Name -eq "home2.html"
    
    $h1Active = if ($isHome1) { " active" } else { "" }
    $h1Aria = if ($isHome1) { ' aria-current="page"' } else { "" }
    
    $h2Active = if ($isHome2) { " active" } else { "" }
    $h2Aria = if ($isHome2) { ' aria-current="page"' } else { "" }
    
    # Replacement block with indentation
    $replacement = @"
<li class="nav-item">
                            <a class="nav-link$h1Active"$h1Aria href="home1.html">Home 1</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link$h2Active"$h2Aria href="home2.html">Home 2</a>
                        </li>
"@

    # Regex for Home Nav Item
    # (?s) enables single-line mode (dot matches newline)
    # matching <li class="nav-item"> ... <a ... href="index.html">Home</a> ... </li>
    # Need to be careful with regex syntax in string
    $pattern = '(?s)<li class="nav-item">\s*<a\s+class="nav-link(?: active)?"(?:\s+aria-current="page")?\s+href="index\.html">Home</a>\s*</li>'
    
    if ($content -match $pattern) {
        $content = $content -replace $pattern, $replacement
        
        # Regex for Brand Link
        # <a class="navbar-brand" href="index.html">
        $brandPattern = '(?i)(<a class="navbar-brand" href=")index\.html(">)';
        $content = $content -replace $brandPattern, '${1}home1.html${2}'
        
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
        Write-Host "Updated $($file.Name)"
    } else {
        Write-Host "No Home nav found in $($file.Name)"
    }
}
