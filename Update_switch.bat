@echo off
chcp 65001 > NUL
setlocal EnableDelayedExpansion

if exist %~dp0stable-diffusion-webui-reForge\comfy\ (
    set REFORGE_CURRENT_VER=v2
    set REFORGE_NEW_VER=v1
) else (
    set REFORGE_CURRENT_VER=v1
    set REFORGE_NEW_VER=v2
)

echo "現在のreForge本体のバージョンは %REFORGE_CURRENT_VER% です。"
echo "- reForge v2：Anima以降の最新モデルに対応、既存の拡張機能との互換性が低い"
echo "- reForge v1：SD1/SD2/SDXLにのみ対応、2026/12/7以降は機能追加なし"
echo.
echo "reForge本体のバージョンを %REFORGE_NEW_VER% に変更しますか？"
echo "変更する場合はすべて大文字で YES と入力してください。"
set /p CHANGE_VER_YES_OR_NO=

if not "!CHANGE_VER_YES_OR_NO!" == "YES" (
    pause & exit /b 1
)

echo "reForge本体のバージョンを %REFORGE_NEW_VER% に変更します。"

if %REFORGE_NEW_VER% == v1 (
    rmdir /S /Q stable-diffusion-webui-reForge\comfy
) else (
    mkdir stable-diffusion-webui-reForge\comfy
)

call %~dp0Update.bat
