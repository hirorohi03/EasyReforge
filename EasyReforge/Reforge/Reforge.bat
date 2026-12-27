@echo off
chcp 65001 > NUL

set REFORGE_BRANCH_NAME=%~1
set CURL_CMD=C:\Windows\System32\curl.exe -kL
set EASY_TOOLS=%~dp0..\..\EasyTools
set GITHUB_CLONE_OR_PULL=%EASY_TOOLS%\Git\GitHub_CloneOrPull.bat
set IS_AMPERE=%EASY_TOOLS%\Nvidia\IsAmpereOrNewer.bat
set LAUNCH_PY=%~dp0..\..\stable-diffusion-webui-reForge\launch.py

set REFORGE_VERSION=
if not exist "%~dp0..\Reforge_Version.txt" ( goto :SKIP_REFORGE_VERSION_CONTROL )
set /p REFORGE_VERSION=<"%~dp0..\Reforge_Version.txt"
)
:SKIP_REFORGE_VERSION_CONTROL

pushd %~dp0..\..

@REM https://github.com/Panchovix/stable-diffusion-webui-reForge
call %GITHUB_CLONE_OR_PULL% Panchovix stable-diffusion-webui-reForge %REFORGE_BRANCH_NAME% %REFORGE_VERSION%
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

popd
pushd %~dp0..\..\stable-diffusion-webui-reForge

call %EASY_TOOLS%\Uv\Uv_Update.bat
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

if not exist venv (
    uv venv venv --python 3.12.16 --seed
    if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )
)
call venv\Scripts\activate.bat
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

@REM https://github.com/woct0rdho/triton-windows/releases
@REM https://github.com/triton-lang/triton-windows/releases
@REM https://github.com/woct0rdho/SageAttention/releases

if %REFORGE_BRANCH_NAME%==main-pre-newbackend (
    echo uv pip install -qq torch==2.9.1 torchvision --index-url https://download.pytorch.org/whl/cu128
    uv pip install -qq torch==2.9.1 torchvision --index-url https://download.pytorch.org/whl/cu128
    if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )

    echo uv pip install -qq triton-windows==3.5.1.post24
    uv pip install -qq triton-windows==3.5.1.post24
    if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )

    echo uv pip install -qq https://github.com/woct0rdho/SageAttention/releases/download/v2.2.0-windows.post4/sageattention-2.2.0+cu128torch2.9.0andhigher.post4-cp39-abi3-win_amd64.whl
    uv pip install -qq https://github.com/woct0rdho/SageAttention/releases/download/v2.2.0-windows.post4/sageattention-2.2.0+cu128torch2.9.0andhigher.post4-cp39-abi3-win_amd64.whl
    if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )
) else (
    echo uv pip install -qq nvidia-vfx
    uv pip install -qq nvidia-vfx
    if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )
)

echo uv pip install -qq https://github.com/abetlen/llama-cpp-python/releases/download/v0.3.37-cu132/llama_cpp_python-0.3.37-py3-none-win_amd64.whl
uv pip install -qq https://github.com/abetlen/llama-cpp-python/releases/download/v0.3.37-cu132/llama_cpp_python-0.3.37-py3-none-win_amd64.whl
if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )

call %IS_AMPERE%
if %ERRORLEVEL% equ 0 (
    @rem --use-flash-attention: not allowed with argument --use-sage-attention
    set "LAUNCH_ARGS=--use-uv --exit --use-sage-attention"
) else (
    set "LAUNCH_ARGS=--use-uv --exit"
)

if %REFORGE_BRANCH_NAME%==main-pre-newbackend (
    echo uv pip install -qq -r .\requirements_versions.txt
    uv pip install -qq -r .\requirements_versions.txt
    if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )
) else (
    echo python %LAUNCH_PY% %LAUNCH_ARGS%
    python %LAUNCH_PY% %LAUNCH_ARGS%
    if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )
)

echo xcopy /SQY %~dp0src\stable-diffusion-webui-reForge\*.* .\
xcopy /SQY %~dp0src\stable-diffusion-webui-reForge\*.* .\

popd
