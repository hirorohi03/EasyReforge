 # Relationships Between BAT Files
- Install
    - EasyReforgeInstaller.bat
- Update
    - Update.bat
```
EasyReforgeInstaller.bat ─┐
Update.bat ───────────────┴─ EasyReforge\Setup.bat
                              ├─ Reforge\Reforge.bat
                              ├─ Reforge\ReforgeExtension.bat
                              └─ Reforge\ReforgeLink.bat
```
- Launch
    - Reforge.bat
    - Reforge_Fast.bat
```
Reforge_Fast.bat
 └─ Reforge.bat
     └─ Reforge_NoOptions.bat
         ├─ Update.bat (if not exist venv)
         ├─ EasyReforge\Reforge\ReforgeConfig.bat
         ├─ EasyReforge\Reforge\ReforgeUiConfig.bat
         └─ stable-diffusion-webui-reForge\webui.bat
```
