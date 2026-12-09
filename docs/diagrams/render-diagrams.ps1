# Renders all Mermaid (.mmd) diagrams in this directory into SVG and PNG files.
# Uses local npx if Node.js is installed, otherwise falls back to Docker (minlag/mermaid-cli).
$ErrorActionPreference = "Stop"
$DiagramDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$MmdFiles = Get-ChildItem -Path $DiagramDir -Filter "*.mmd"

$UseNpx = [bool](Get-Command npx -ErrorAction SilentlyContinue)
$UseDocker = [bool](Get-Command docker -ErrorAction SilentlyContinue)

if (-not $UseNpx -and -not $UseDocker) {
    throw "Neither 'npx' (Node.js) nor 'docker' was found on PATH. Install Node.js or start Docker Desktop to render diagrams."
}

foreach ($file in $MmdFiles) {
    $base = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)
    $svgOut = Join-Path $DiagramDir "$base.svg"
    $pngOut = Join-Path $DiagramDir "$base.png"
    Write-Host "Rendering $($file.Name) -> $base.svg / $base.png"
    if ($UseNpx) {
        npx -y @mermaid-js/mermaid-cli -i $file.FullName -o $svgOut -b transparent
        if ($LASTEXITCODE -ne 0) { throw "Failed to render $svgOut via npx" }
        npx -y @mermaid-js/mermaid-cli -i $file.FullName -o $pngOut -b white -s 2
        if ($LASTEXITCODE -ne 0) { throw "Failed to render $pngOut via npx" }
    } else {
        docker run --rm -v "${DiagramDir}:/data" minlag/mermaid-cli -i "/data/$($file.Name)" -o "/data/$base.svg" -b transparent
        if ($LASTEXITCODE -ne 0) { throw "Failed to render $svgOut via docker" }
        docker run --rm -v "${DiagramDir}:/data" minlag/mermaid-cli -i "/data/$($file.Name)" -o "/data/$base.png" -b white -s 2
        if ($LASTEXITCODE -ne 0) { throw "Failed to render $pngOut via docker" }
    }
}

Write-Host "All $($MmdFiles.Count) diagrams rendered successfully."
