# CIRS – Centralised Investigation Report System

## About

CIRS helps police officers work with investigation reports across language barriers. An officer can create a report, search for it and view it, and translate its facts into a preferred language.

## The Problem

Reports are often written in the local language of the place where they are registered. An officer in another state may not be able to read them. For example, an inspector in Tamil Nadu may need to understand a report written in Hindi. With this project, the inspector can translate the report facts into Tamil.

> **Prototype warning:** This project is for demonstration only. Its login is implemented in client-side JavaScript and is not secure authentication. Reports are stored in the browser's session storage. Do not use it to store real investigation records, personal information, or confidential data.

## Features

- Demo login and direct demo access.
- Create, search and view investigation reports.
- Suggest similar cases using matching crime types.
- Translate report facts using a local LibreTranslate service, with a public endpoint fallback.
- Export reports as password-encrypted JSON (AES-GCM with a PBKDF2-derived key).
- Import and merge or replace reports from an encrypted export.

## Requirements

- Windows 10/11 with PowerShell 5.1 or later.
- [Node.js LTS](https://nodejs.org/) (provides `npm`/`npx`).
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) running.
- An internet connection for the first-time Docker image download, Tailwind CDN, and public translation fallback.

## Run on Windows

1. Clone or download this repository.
2. Keep `index.html` and `setup_demo.ps1` in the same folder.
3. Start Docker Desktop and wait until its engine is running.
4. Open PowerShell in the repository folder.
5. Run:

   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\setup_demo.ps1
   ```

6. Open [http://localhost:8080/index.html](http://localhost:8080/index.html).

The script starts LibreTranslate in Docker on port `5000` and serves the project on port `8080`. It uses `npx` to run `http-server`; a `package.json` is not needed.

### Demo access

- Default demo password: `cirs2025`
- You can also select **Use Demo** on the login screen.

The password and demo bypass are visible in the frontend source. They are convenience features, not security controls.

## Data and browser storage

Reports are stored in `sessionStorage`, so they are scoped to the current browser tab/session and may be lost when that session ends. Use encrypted export to save a copy before closing the session. The language preference is stored in `localStorage`.

## LibreTranslate

The app first tries the local service at `http://localhost:5000/translate`. If that fails, it attempts the configured public LibreTranslate endpoint. Public service availability, rate limits and CORS policies are outside this project's control.

## License

No license has been applied yet. Add a license only if you have the rights to release this project under its terms.
