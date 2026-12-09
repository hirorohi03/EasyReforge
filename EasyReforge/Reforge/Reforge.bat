@echo off
chcp 65001 > NUL

set REFORGE_BRANCH_NAME=%~1
set CURL_CMD=C:\Windows\System32\curl.exe -kL
set EASY_TOOLS=%~dp0..\..\EasyTools
set GITHUB_CLONE_OR_PULL=%EASY_TOOLS%\Git\GitHub_CloneOrPull.bat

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
    echo uv pip install -qq torch==2.15.0 torchvision --index-url https://download.pytorch.org/whl/cu134
    uv pip install -qq torch==2.15.0 torchvision --index-url https://download.pytorch.org/whl/cu134
    if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )

    echo uv pip install -qq triton-windows==3.9.0.post30
    uv pip install -qq triton-windows==3.9.0.post30
    if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )

    echo uv pip install -qq https://github.com/woct0rdho/SageAttention/releases/download/v2.2.0-windows.post6/sageattention-2.2.0+cu130torch2.10.0andhigher.post6-cp310-abi3-win_amd64.whl
    uv pip install -qq https://github.com/woct0rdho/SageAttention/releases/download/v2.2.0-windows.post6/sageattention-2.2.0+cu130torch2.10.0andhigher.post6-cp310-abi3-win_amd64.whl
    if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )

    echo uv pip install -qq nvidia-vfx
    uv pip install -qq nvidia-vfx
    if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )
)

set "TRITON_CACHE=C:\Users\%USERNAME%\.triton\cache"
set "TORCH_INDUCTOR_TEMP=C:\Users\%USERNAME%\AppData\Local\Temp\torchinductor_%USERNAME%"

if not exist "%TRITON_CACHE%" ( goto :EASY_TRITON_CACHE_NOT_FOUND )
echo rmdir /S /Q "%TRITON_CACHE%"
rmdir /S /Q "%TRITON_CACHE%"
@REM if %ERRORLEVEL% neq 0 ( pause & exit /b 1 )
:EASY_TRITON_CACHE_NOT_FOUND

if not exist "%TORCH_INDUCTOR_TEMP%" ( goto :EASY_TORCH_INDUCTOR_TEMP_NOT_FOUND )
echo rmdir /S /Q "%TORCH_INDUCTOR_TEMP%"
rmdir /S /Q "%TORCH_INDUCTOR_TEMP%"
@REM if %ERRORLEVEL% neq 0 ( pause & exit /b 1 )
:EASY_TORCH_INDUCTOR_TEMP_NOT_FOUND

@REM set LLAMA_CPP_WHL=llama_cpp_python-0.3.4-cp310-cp310-win_amd64.whl
@REM if exist %LLAMA_CPP_WHL% ( goto :LLAMA_CPP_INSTALLED )

@REM echo %CURL_CMD% -O https://github.com/abetlen/llama-cpp-python/releases/download/v0.3.4-cu124/%LLAMA_CPP_WHL%
@REM %CURL_CMD% -O https://github.com/abetlen/llama-cpp-python/releases/download/v0.3.4-cu124/%LLAMA_CPP_WHL%
@REM if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )

@REM echo pip install -qq %LLAMA_CPP_WHL%
@REM pip install -qq %LLAMA_CPP_WHL%
@REM if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )

@REM :LLAMA_CPP_INSTALLED

echo uv pip install -qq -r .\requirements_versions.txt
uv pip install -qq -r .\requirements_versions.txt
if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )

echo xcopy /SQY %~dp0src\stable-diffusion-webui-reForge\*.* .\
xcopy /SQY %~dp0src\stable-diffusion-webui-reForge\*.* .\

popd
