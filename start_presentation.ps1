$ErrorActionPreference = 'Stop'

$root = Join-Path $PSScriptRoot 'build/web'
if (-not (Test-Path $root)) {
    Write-Host 'Не найден каталог build/web. Сначала выполните сборку: flutter build web --release'
    exit 1
}

$port = 8045
$url = "http://localhost:$port/"

$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add($url)

try {
    $listener.Start()
} catch {
    Write-Host "Не удалось запустить локальный сервер на $url. Возможно, порт занят."
    exit 1
}

Write-Host "Презентация доступна на $url"
Write-Host 'Откроется браузер. Для завершения закройте это окно.'

Start-Process $url

function Get-ContentType($path) {
    switch ([IO.Path]::GetExtension($path).ToLower()) {
        '.html' { 'text/html; charset=utf-8' }
        '.htm'  { 'text/html; charset=utf-8' }
        '.js'   { 'application/javascript; charset=utf-8' }
        '.json' { 'application/json; charset=utf-8' }
        '.css'  { 'text/css; charset=utf-8' }
        '.png'  { 'image/png' }
        '.jpg'  { 'image/jpeg' }
        '.jpeg' { 'image/jpeg' }
        '.svg'  { 'image/svg+xml' }
        '.ico'  { 'image/x-icon' }
        '.wasm' { 'application/wasm' }
        '.otf'  { 'font/otf' }
        '.ttf'  { 'font/ttf' }
        default { 'application/octet-stream' }
    }
}

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $relativePath = $context.Request.Url.AbsolutePath.TrimStart('/')
        if ([string]::IsNullOrWhiteSpace($relativePath)) {
            $relativePath = 'index.html'
        }
        $filePath = Join-Path $root $relativePath

        if (-not (Test-Path $filePath)) {
            $context.Response.StatusCode = 404
            $bytes = [Text.Encoding]::UTF8.GetBytes('404 Not Found')
            $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
            $context.Response.Close()
            continue
        }

        try {
            $bytes = [IO.File]::ReadAllBytes($filePath)
            $context.Response.ContentType = Get-ContentType $filePath
            $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        } finally {
            $context.Response.Close()
        }
    }
} finally {
    $listener.Stop()
    $listener.Close()
}
