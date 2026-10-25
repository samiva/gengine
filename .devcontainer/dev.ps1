# Start the gengine Linux container without VS Code and run something in it.
#   .\dev.ps1 claude    Claude Code inside the container (default)
#   .\dev.ps1 shell     bash
#   .\dev.ps1 build     configure + build into build-linux
#   .\dev.ps1 run       build, then run graphic-stuff; the window opens on the Windows desktop (WSLg)
#   .\dev.ps1 down      stop and remove the container (volumes are kept)
#   .\dev.ps1 rebuild   rebuild the image
param([ValidateSet('claude', 'shell', 'build', 'run', 'down', 'rebuild')][string]$Action = 'claude')

$compose = @('compose', '-f', (Join-Path $PSScriptRoot 'compose.yaml'))

switch ($Action) {
    'down'    { docker @compose down; return }
    'rebuild' { docker @compose build; return }
}

docker @compose up -d --build
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

switch ($Action) {
    'claude' { docker @compose exec dev claude }
    'shell'  { docker @compose exec dev bash }
    { $_ -in 'build', 'run' } {
        docker @compose exec dev bash -c 'cmake -S gengine -B build-linux -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DOPENGL_opengl_LIBRARY= && cmake --build build-linux'
        if ($Action -eq 'run' -and $LASTEXITCODE -eq 0) {
            docker @compose exec -w /workspaces/project-gengine/gengine dev bin/graphic-stuff
        }
    }
}
