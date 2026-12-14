@echo off
chcp 65001 > NUL

set REFORGE_BRANCH_NAME=%~1
set EASY_TOOLS=%~dp0..\..\EasyTools
set JUNCTION=%EASY_TOOLS%\Link\Junction.bat

pushd %~dp0..\..\stable-diffusion-webui-reForge

call %JUNCTION% models\adetailer ..\Model\adetailer
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

call %JUNCTION% models\ControlNet ..\Model\ControlNet
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

call %JUNCTION% models\ESRGAN ..\Model\ESRGAN
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

call %JUNCTION% models\Lora ..\Model\Lora
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

call %JUNCTION% models\Stable-diffusion ..\Model\Stable-diffusion
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

if not %REFORGE_BRANCH_NAME%==main-pre-newbackend (
    call %JUNCTION% models\text_encoders ..\Model\text_encoders
    if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )
)

call %JUNCTION% models\VAE ..\Model\VAE
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )


if %REFORGE_BRANCH_NAME%==main-pre-newbackend (
    call %JUNCTION% extensions\sd-dynamic-prompts\wildcards ..\Model\wildcards 
    if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )
) else (
    call %JUNCTION% extensions\sd-dynamic-prompts-reforge\wildcards ..\Model\wildcards 
    if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )
)

if not exist ..\Model\wildcards\1girl.txt ( copy /Y %~dp0src\1girl.txt ..\Model\wildcards\ )
if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )
if not exist ..\Model\wildcards\play.txt ( copy /Y %~dp0src\play.txt ..\Model\wildcards\ )
if %ERRORLEVEL% neq 0 ( pause & popd & exit /b 1 )

if not exist outputs\txt2img-images\ ( mkdir outputs\txt2img-images )
if not exist outputs\img2img-images\ ( mkdir outputs\img2img-images )
if not exist outputs\extras-images\ ( mkdir outputs\extras-images )
if not exist outputs\txt2img-grids\ ( mkdir outputs\txt2img-grids )
if not exist outputs\img2img-grids\ ( mkdir outputs\img2img-grids )
if not exist log\images\ ( mkdir log\images )

call %JUNCTION% ..\OutputReforge outputs
if %ERRORLEVEL% neq 0 ( popd & exit /b 1 )

popd rem %~dp0..\..\stable-diffusion-webui-reForge
