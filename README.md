# Spring Boot 3 + Vue Project

Spring Boot 3.0.13 backend and Vue 3 + Vite frontend.

## Prerequisites

- Java 17+
- Maven 3.8+
- Node.js 18+
- npm 9+

## Run Backend

```powershell
.\scripts\dev-backend.ps1
```

Backend runs at `http://localhost:8080`.

## Run Frontend

```powershell
.\scripts\dev-frontend.ps1
```

Frontend runs at `http://localhost:5173` and proxies `/api` requests to the backend.

## Build

```powershell
cd backend
..\tools\apache-maven-3.9.15\bin\mvn.cmd clean package

cd ../frontend
$env:PATH='C:\Program Files\nodejs;' + $env:PATH
node 'C:\Program Files\nodejs\node_modules\npm\bin\npm-cli.js' run build
```
