@echo off
REM ============================================================
REM SaadBenhmid Skills Installer for Claude Code (Windows)
REM ============================================================

echo.
echo ================================================
echo   Claude Code Skills Installer
echo   by SaadBenhmid
echo ================================================
echo.

REM ---- Install shopify-store-builder skill ----
echo ^>^> Downloading shopify-store-builder skill...
set TEMP_SKILL=%TEMP%\shopify-store-builder.skill
curl -sL -o "%TEMP_SKILL%" "https://github.com/SaadBenhmid/shopify-store-builder-skill/releases/latest/download/shopify-store-builder.skill"

if exist "%TEMP_SKILL%" (
    echo    Downloaded successfully.
    echo    Double-click the file to install: %TEMP_SKILL%
    echo    Or drag it into a Claude Code conversation.
    start "" "%TEMP_SKILL%"
) else (
    echo    FAILED to download. Check your internet connection.
)

echo.

REM ---- Nano Banana MCP ----
echo ^>^> Nano Banana MCP Setup (AI image generation)
echo.
echo    Get a free Gemini API key at:
echo    https://aistudio.google.com/app/apikey
echo.
set /p GEMINI_KEY="   Enter your Gemini API key (or press Enter to skip): "

if not "%GEMINI_KEY%"=="" (
    echo.
    echo    Run this command in Claude Code to add Nano Banana:
    echo    claude mcp add nano-banana npx nano-banana-mcp -e GEMINI_API_KEY=%GEMINI_KEY%
    echo.
    where claude >nul 2>nul && (
        claude mcp add nano-banana npx nano-banana-mcp -e "GEMINI_API_KEY=%GEMINI_KEY%"
        echo    Nano Banana MCP configured!
    ) || (
        echo    Claude CLI not found. Add manually using the command above.
    )
) else (
    echo    Skipped. Add later with:
    echo    claude mcp add nano-banana npx nano-banana-mcp -e GEMINI_API_KEY=your-key
)

echo.
echo ================================================
echo   Installation Complete!
echo ================================================
echo.
pause
