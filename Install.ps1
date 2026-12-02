$ErrorActionPreference = 'Stop'

$site = $PSScriptRoot
$assets = Join-Path $site 'assets'
$port = 8782

$version = (Get-Content (Join-Path $site 'VERSION') -Raw).Trim()

Write-Host "IT. Brandbook v$version" -ForegroundColor Green
Write-Host 'Checking local assets...'

$required = @(
    'index.html',
    'app.js',
    'style.css',
    'generators.js',
    'assets\products.json',
    'assets\products',
    'assets\fonts'
)

foreach ($item in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $site $item))) {
        throw "Missing required resource: $item"
    }
}

$products = Get-Content (Join-Path $assets 'products.json') -Raw -Encoding UTF8 | ConvertFrom-Json

foreach ($p in $products) {
    foreach ($v in @('full', 'compact', 'micro')) {
        $f = Join-Path $assets "products\$($p.id.ToLowerInvariant())\$v.svg"

        if (-not (Test-Path -LiteralPath $f)) {
            throw "Missing product icon: $f"
        }
    }
}

$python = $null
$pythonArgs = @()

foreach ($candidate in @('python', 'python3', 'py')) {
    if (Get-Command $candidate -ErrorAction SilentlyContinue) {
        $argsToTest = @()
        if ($candidate -eq 'py') {
            $argsToTest = @('-3')
        }

        & $candidate @argsToTest -c "import sys; sys.exit(0 if sys.version_info.major == 3 else 1)" 2>$null

        if ($LASTEXITCODE -eq 0) {
            $python = $candidate
            $pythonArgs = $argsToTest
            break
        }
    }
}

if (-not $python) {
    throw 'Python 3 is required. Install it from https://www.python.org/downloads/'
}

$listener = Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue

if ($listener) {
    throw "Port $port is already in use."
}

Write-Host 'Assets verified successfully.' -ForegroundColor Green
Write-Host "Open http://127.0.0.1:$port/ in your browser."
Write-Host 'Press Ctrl+C to stop the server.'

& $python @pythonArgs -m http.server $port --bind 127.0.0.1 --directory $site
