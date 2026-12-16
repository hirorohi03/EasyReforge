import json
import os
import sys
import winreg
from datetime import datetime


class ReforgeConfig:
    DEBUG_MODE = False

    def __init__(self, cfg_path):
        self.updaters = {
            "0.0.0": self.update_0_0_0,
            "0.1.0": self.update_0_1_0,
            "0.1.2": self.update_0_1_2,
            "0.1.4": self.update_0_1_4,
            "0.1.5": self.update_0_1_5,
            "0.2.6": self.update_0_2_6,
            "0.3.0": self.update_0_3_0,
            "0.3.1": self.update_0_3_1,
        }
        self.styles_csv_path = os.path.join(os.path.dirname(cfg_path), "styles.csv")

        if not os.path.exists(cfg_path):
            with open(cfg_path, "w", encoding="utf-8") as f:  # BOM 不可
                json.dump(
                    {  # InfiniteImageBrowsing が WebUI 上での初回保存前に参照するため
                        "outdir_samples": "",
                        "outdir_txt2img_samples": "outputs\\txt2img-images",
                        "outdir_img2img_samples": "outputs\\img2img-images",
                        "outdir_extras_samples": "outputs\\extras-images",
                        "outdir_grids": "",
                        "outdir_txt2img_grids": "outputs\\txt2img-grids",
                        "outdir_img2img_grids": "outputs\\img2img-grids",
                        "outdir_save": "log\\images",
                        "outdir_init_images": "outputs\\init-images",
                    },
                    f,
                )

        with open(cfg_path, "r+", encoding="utf-8") as f:
            cfg = json.load(f)
            if "easy_reforge_config_version" not in cfg:  # ファイル生成なし対策
                cfg["easy_reforge_config_version"] = "0.0.0"

            if self.DEBUG_MODE:
                cfg["easy_reforge_config_version"] = "0.0.0"

            if self.update(cfg):
                f.seek(0)
                json.dump(cfg, f, indent=4)
                f.truncate()

    def backup_styles_csv(self):
        if os.path.exists(self.styles_csv_path):
            styles_path, ext = os.path.splitext(self.styles_csv_path)
            timestamp = datetime.now().strftime("%Y%m%d_%H%M_%S%f")
            os.rename(self.styles_csv_path, f"{styles_path}_{timestamp}{ext}")

    def update(self, cfg):
        version = cfg["easy_reforge_config_version"]
        if version not in self.updaters:
            return False
        self.updaters[version](cfg)
        self.update(cfg)
        return True

    def update_0_0_0(self, cfg):
        cfg["easy_reforge_config_version"] = "0.1.0"

        cfg["export_for_4chan"] = False
        cfg["lora_preferred_name"] = "Filename"
        cfg["ui_extra_networks_tab_reorder"] = "LoRA,Checkpoints,Textual Inversion"
        cfg["emphasis"] = "No norm"
        cfg["lora_show_all"] = True
        cfg["extra_networks_tree_view_default_width"] = 300
        cfg["hires_fix_show_sampler"] = True
        cfg["hires_fix_show_prompts"] = True
        cfg["interrupt_after_current"] = False
        cfg["quicksettings_list"] = [
            "sd_model_checkpoint",
            "sd_vae",
            "tac_tagFile",
        ]  # "CLIP_stop_at_last_layers"

        cfg["dp_wildcard_manager_no_sort"] = True
        cfg["ch_dl_lyco_to_lora"] = True
        cfg["ch_nsfw_threshold"] = "XXX"
        cfg["tac_showWikiLinks"] = True
        cfg["tipo_no_extra_input"] = True
        cfg["ad_save_images_before"] = True
        cfg["ad_bbox_sortby"] = "Area (large to small)"

    def update_0_1_0(self, cfg):
        cfg["easy_reforge_config_version"] = "0.1.2"

        cfg["disable_weights_auto_swap"] = False

    def update_0_1_2(self, cfg):
        cfg["easy_reforge_config_version"] = "0.1.4"

        cfg["bilingual_localization_file"] = "ja_JP"

    def update_0_1_4(self, cfg):
        cfg["easy_reforge_config_version"] = "0.1.5"

        cfg["infotext_skip_pasting"] = ["Emphasis"]

        self.backup_styles_csv()

    def update_0_1_5(self, cfg):
        cfg["easy_reforge_config_version"] = "0.2.6"

        self.backup_styles_csv()

#    def update_0_2_3(self, cfg):
#        cfg["easy_reforge_config_version"] = "0.2.4"
#
#        cfg["stealth_pnginfo_opt"] = "None"
#
#    def update_0_2_4(self, cfg):
#        cfg["easy_reforge_config_version"] = "0.2.5"
#
#        cfg["stealth_pnginfo_option"] = "None"
#
    def update_0_2_6(self, cfg):
        cfg["easy_reforge_config_version"] = "0.3.0"

        key_path = r"Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"
        with winreg.OpenKey(winreg.HKEY_CURRENT_USER, key_path) as key:
            value, _ = winreg.QueryValueEx(key, "AppsUseLightTheme")
        if not value:
            cfg["enable_checker_custom_color"] = True
            cfg["enable_checker_custom_color_enable"] = "#076f75"
            cfg["enable_checker_custom_color_disable"] = "#636363"
            cfg["enable_checker_custom_color_dropdown_enable"] = "#233873"
            cfg["enable_checker_custom_color_dropdown_disable"] = "#636363"
            cfg["enable_checker_custom_color_zero_weihgt"] = "#636363"
            cfg["enable_checker_custom_color_invalid_additional_networks"] = "#ed9797"

    def update_0_3_0(self, cfg):
        cfg["easy_reforge_config_version"] = "0.3.1"

#        cfg["tac_maxResults"] = "10" # Tag Autocomplete Maximum results

        cfg["disabled_extensions"] = [
            "model-keyword",
        ]

        self.backup_styles_csv()

    def update_0_3_1(self, cfg):
        cfg["easy_reforge_config_version"] = "0.3.2"

        cfg["tac_maxResults"] = 10 # Tag Autocomplete Maximum results

        self.backup_styles_csv()

if __name__ == "__main__":
    forge_config = ReforgeConfig(sys.argv[1])
