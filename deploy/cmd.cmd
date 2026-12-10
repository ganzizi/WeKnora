@echo off
setlocal
rem Prefer Git Bash: System32\bash.exe is WSL and cannot read a Windows path.
set "BASH_EXE="
if exist "%ProgramFiles%\Git\bin\bash.exe" set "BASH_EXE=%ProgramFiles%\Git\bin\bash.exe"
if not defined BASH_EXE if exist "%ProgramFiles%\Git\usr\bin\bash.exe" set "BASH_EXE=%ProgramFiles%\Git\usr\bin\bash.exe"
if not defined BASH_EXE (
  for /f "delims=" %%B in ('where bash 2^>nul') do (
    if not defined BASH_EXE set "BASH_EXE=%%B"
  )
)
if not defined BASH_EXE (
  echo Git Bash is required. Install Git for Windows or add its bash.exe to PATH.
  exit /b 1
)
"%BASH_EXE%" "%~dp0cmd" %*
exit /b %errorlevel%
