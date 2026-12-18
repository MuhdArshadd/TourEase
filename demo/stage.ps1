$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    flutter build web --base-href=/app/ --no-web-resources-cdn
    if ($LASTEXITCODE -ne 0) { throw 'Flutter web build failed.' }

    $static = Join-Path $PSScriptRoot '.vercel/output/static'
    $app = Join-Path $static 'app'
    New-Item -ItemType Directory -Path $app -Force | Out-Null
    Copy-Item -Path 'build/web/*' -Destination $app -Recurse -Force
    Copy-Item -LiteralPath 'site/index.html' -Destination $static -Force
    $routes = @{
        version = 3
        routes = @(
            @{ src = '^/app/?$'; dest = '/app/index.html' },
            @{ handle = 'filesystem' }
        )
    }
    $routes | ConvertTo-Json -Depth 4 | Set-Content '.vercel/output/config.json' -Encoding ascii
} finally {
    Pop-Location
}
