$files = Get-ChildItem -Path . -Filter *.html

foreach ($file in $files) {
    $content = Get-Content -Path $file.FullName -Raw
    $modified = $false
    
    # 1. Dashboard Style Nav Item
    # <li class="nav-item active"><a class="nav-link" href="index.html">Home</a></li>
    # (?s) for single line
    $patternDashboard = '(?s)<li class="nav-item(?:\s+active)?">\s*<a class="nav-link"\s+href="index\.html">Home</a>\s*</li>'
    
    $replacementDashboard = @"
<li class="nav-item">
                                <a class="nav-link" href="home1.html">Home 1</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="home2.html">Home 2</a>
                            </li>
"@

    if ($content -match $patternDashboard) {
        $content = $content -replace $patternDashboard, $replacementDashboard
        $modified = $true
        Write-Host "Updated Dashboard-style nav in $($file.Name)"
    }

    # 2. Sidebar/Dashboard Brand Link
    # <a class="navbar-brand text-decoration-none" href="index.html">
    $patternSidebarBrand = '(<a class="navbar-brand text-decoration-none" href=")index\.html(">)';
    if ($content -match $patternSidebarBrand) {
        $content = $content -replace $patternSidebarBrand, '${1}home1.html${2}'
        $modified = $true
        Write-Host "Updated Sidebar brand in $($file.Name)"
    }
    
    # 3. Standard Brand Link (if missed)
    # <a class="navbar-brand" href="index.html">
    $patternStandardBrand = '(<a class="navbar-brand" href=")index\.html(">)';
    if ($content -match $patternStandardBrand) {
        $content = $content -replace $patternStandardBrand, '${1}home1.html${2}'
        $modified = $true
        Write-Host "Updated Standard brand in $($file.Name)"
    }

    if ($modified) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
    } else {
        Write-Host "No changes in $($file.Name)"
    }
}
