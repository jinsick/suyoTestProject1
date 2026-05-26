$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$NodeHome = "C:\Program Files\nodejs"
$NpmCli = Join-Path $NodeHome "node_modules\npm\bin\npm-cli.js"
$Node = Join-Path $NodeHome "node.exe"

if (-not (Test-Path $Node)) {
    throw "Node.js was not found at $Node"
}

if (-not (Test-Path $NpmCli)) {
    throw "npm CLI was not found at $NpmCli"
}

$env:PATH = "$NodeHome;$env:PATH"
Set-Location (Join-Path $Root "frontend")
& $Node $NpmCli run dev
