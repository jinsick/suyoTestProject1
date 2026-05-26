$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$Maven = Join-Path $Root "tools\apache-maven-3.9.15\bin\mvn.cmd"
$JavaHome = "C:\Program Files\Eclipse Adoptium\jdk-17.0.19.10-hotspot"

if (-not (Test-Path $Maven)) {
    throw "Maven was not found at $Maven"
}

if (Test-Path $JavaHome) {
    $env:JAVA_HOME = $JavaHome
    $env:PATH = "$JavaHome\bin;$env:PATH"
}

Set-Location $Root
& $Maven spring-boot:run
