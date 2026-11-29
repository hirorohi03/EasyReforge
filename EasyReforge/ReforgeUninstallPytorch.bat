@echo off
chcp 65001 > NUL
set EASY_TOOLS=%~dp0..\EasyTools

pushd %~dp0..\stable-diffusion-webui-reForge

call %EASY_TOOLS%\Uv\Uv_SetPath.bat
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )
call venv\Scripts\activate.bat
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

echo uv pip uninstall torch torchvision
uv pip uninstall torch torchvision
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

popd rem %~dp0..\stable-diffusion-webui-reForge
