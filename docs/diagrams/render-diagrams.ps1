# Renders all Mermaid (.mmd) diagrams in this directory into SVG and PNG files.
$ErrorActionPreference = "Stop"
$DiagramDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$MmdFiles = Get-ChildItem -Path $DiagramDir -Filter "*.mmd"

foreach ($file in $MmdFiles) {
    $base = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)
    $svgOut = Join-Path $DiagramDir "$base.svg"
    $pngOut = Join-Path $DiagramDir "$base.png"
    Write-Host "Rendering $($file.Name) -> $base.svg / $base.png"
    npx -y @mermaid-js/mermaid-cli -i $file.FullName -o $svgOut -b transparent
    npx -y @mermaid-js/mermaid-cli -i $file.FullName -o $pngOut -b white -s 2
}

Write-Host "All $($MmdFiles.Count) diagrams rendered successfully."
