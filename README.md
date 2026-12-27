<div align="center">

# EasyReforge-Next

[Stable Diffusion WebUI reForge](https://github.com/Panchovix/stable-diffusion-webui-reForge) をコアとした画像生成環境の１クリックインストーラー

**Windows** 用 🔹 Nvidia GPU（GeForce RTX 20/GTX 16シリーズ以降）対応

</div>

---

This project is a fork of [EasyReforge](https://github.com/Zuntan03/EasyReforge).<BR>
本プロジェクトはZuntan03氏の[EasyReforge](https://github.com/Zuntan03/EasyReforge)をベースにしたforkです。

📋 リリース当時の解説記事：[「2026年3月25日 EasyReforge-Nextを公開しました」](https://note.com/hirorohi03/n/nb8d3a31b3548)

---

> [!IMPORTANT]
> EasyReforge-Nextのコアである[Stable Diffusion WebUI reForge](https://github.com/Panchovix/stable-diffusion-webui-reForge)は、2026年12月7日にv1からv2に大幅更新されました。
> 本パッケージはv1またはv2の好きな方に**随時切り替えて**利用することができます。
> - v1: [main-pre-newbackendブランチ](https://github.com/Panchovix/stable-diffusion-webui-reForge/tree/main-pre-newbackend)
>     - 旧Forgeを発展させたバックエンド + Gradio 3.41.2
>     - SD1/SD2/SDXLのみをサポート
>     - 2026年12月7日のmainブランチの状態を維持
>     - 拡張機能は従来のまま
> - v2: [mainブランチ](https://github.com/Panchovix/stable-diffusion-webui-reForge/tree/main)
>     - 最新のComfyUIから取り込んだバックエンド + Gradio 6.33.0
>     - SD1/SD2/SDXLはv1の処理を維持
>     - Anima, Krea2, MOSS-Image, MiniMax-H3等の新しいモデルをサポート
>     - 拡張機能の互換性は低下、v2用に変更・削除（詳細は[インストールされる拡張機能](#-インストールされる拡張機能)）
>
> 📋 v2の解説記事：[「reForgeがDevブランチで最新モデル対応など大規模更新したので調べてみた」](https://note.com/hirorohi03/n/n6cd701bfe6d7)

> [!IMPORTANT]
> **2026年12月9日18時以前からEasyReforge-Nextを使用している方へ**
> - 2026年12月6日以前に新規インストールまたは `Update.bat` で更新された場合
>     - 既存環境はv1です。更新する場合は[更新方法](#-更新方法)をよくお読みください。
> - 2026年12月7日～12月9日18時に新規インストールまたは `Update.bat` で更新された場合
>     - [既知の制限事項](#%EF%B8%8F-既知の制限事項)をお読みください。
> - 2026年11月29日以前に新規インストールされた場合
>     - 既存venvはPython 3.10のためv2では非推奨です。v2を使用する場合はエクスプローラー等で一旦 `stable-diffusion-webui-reForge\venv` を削除してください。次にreForgeを起動する際にPython 3.12でvenvが再構築されます。

## 📋 目次

- [オリジナルのEasyReforgeからの変更点](#-オリジナルのEasyReforgeからの変更点)
- [インストールされる拡張機能](#-インストールされる拡張機能)
- [動作要件](#%EF%B8%8F-動作要件)
- [インストール方法](#%EF%B8%8F-インストール方法)
- [起動方法](#-起動方法)
- [使用方法](#%EF%B8%8F-使用方法)
- [更新方法](#-更新方法)
- [更新履歴](#-更新履歴)
- [既知の制限事項](#%EF%B8%8F-既知の制限事項)
- [問い合わせ](#-問い合わせ)
- [開発・クレジット](#-開発クレジット)
- [免責事項・ライセンス](#%EF%B8%8F-免責事項ライセンス)

## 💕 オリジナルのEasyReforgeからの変更点

基本的な仕様はEasyReforgeを受け継いでいますが、**reForge本体と拡張機能のバージョンを指定、固定しない**ことが最大の違いです。以下に違いを箇条書きします。
- reForge本体を最新にアップデート、バージョン固定なし（ユーザー任意でのバージョン固定も可能）
- 拡張機能を最新にアップデート、バージョン固定なし
- Potable Gitを2.48.1から2.56.1.2にアップデート
- Pyhton (venv) を3.10.6から3.12.16にアップデート
- PyTorchを2.7.1+cu128からアップデート、TritonとSageattentionもそれぞれ対応するものにアップデート
    - v1: PyTorch 2.9.1+cu128
	- v2: PyTorch 2.15.0+cu134
- 拡張機能を追加・変更（以下はv1用）
	- [sd-webui-prompt-all-in-one](https://github.com/Physton/sd-webui-prompt-all-in-one)
	- [model-keyword](https://github.com/mix1009/model-keyword)
	- [sd-webui-cutoff](https://github.com/hnmr293/sd-webui-cutoff)
	- [sd-webui-enable-checker](https://github.com/shirayu/sd-webui-enable-checker)
 	- [sd-webui-forge-spectrum](https://github.com/hirorohi03/sd-webui-forge-spectrum)
	- [stable-diffusion-webui-wd14-tagger](https://github.com/hirorohi03/stable-diffusion-webui-wd14-tagger)
- reForge本体のソースコードパッチによるControlNet Preprocessorの削除
    - inpaint_only_noobai_xl+lama
	- inpaint_only_noobai_xl
- ローカル LLM チャット (llama.cpp) の削除
- A1111, Forge等の不要と思われる機能やファイルの削除

## 🔍 インストールされる拡張機能

reForge v1とv2でインストールされる拡張機能が異なります。v2は検証不足のため拡張機能が正常動作しない場合があります。

<details>
<summary><b>クリックすると開きます</b></summary>
<div style="padding: 15px; border-radius: 8px; margin-top: 10px;">

| 🧩 reForge v1 | 🧩 reForge v2| 📝 Note |
| --- | --- | --- |
| [Aspect Ratio and Resolution Buttons](https://github.com/altoiddealer/--sd-webui-ar-plusplus) | ← | 解像度とアスペクト比ボタンを追加 |
| [Tag Autocomplete](https://github.com/DominikDoom/a1111-sd-webui-tagcomplete) | [TagComplete Neo](https://github.com/eduardoabreu81/sd-webui-tagcomplete-neo) | Booruタグの補完入力 |
| [Adetailer](https://github.com/Bing-su/adetailer) | [ADetailer reForge](https://github.com/Panchovix/ADetailer-reForge) | 自動マスキングとインペインティング |
| [Model Keyword](https://github.com/mix1009/model-keyword) | ← | キーワード（トリガーワード）の自動入力 |
| [reForge-Sigmas\_merge](https://github.com/Panchovix/reForge-Sigmas_merge) | ← | Sigmaのマージとカスタマイズ |
| [Dynamic Prompts extension](https://github.com/adieyal/sd-dynamic-prompts) | [Dynamic Prompts extension<BR>(for reForge v2)](https://github.com/Panchovix/sd-dynamic-prompts-reforge) | ワイルドカードを用いたランダムプロンプト生成|
| [Forge Attention Couple](https://github.com/Haoming02/sd-forge-couple) | [Forge Attention Couple<br>(for reForge v2)](https://github.com/Panchovix/sd-forge-couple-reforge)  | 領域毎に異なるコンディショニングを生成 |
| [Easy Generate Forever](https://github.com/blue-pen5805/sdweb-easy-generate-forever) | ←| 自動で繰り返し生成 |
| [CD(Color/Detail) Tuner](https://github.com/hako-mikan/sd-webui-cd-tuner) | ← | カラー／ディティール調整 |
| [Cutoff - Cutting Off Prompt Effect](https://github.com/hnmr293/sd-webui-cutoff) | N/A (Deleted) | トークンの影響範囲を制限 |
| [Checker of "enable" statuses](https://github.com/shirayu/sd-webui-enable-checker) | N/A (Deleted) | Enableボタンに背景色を付与 |
| [Calibrated Spectrum Adaptive Forecaster](https://github.com/hirorohi03/sd-webui-forge-spectrum) | ← | 生成時間を短縮 |
| [LoRA Block Weight](https://github.com/hako-mikan/sd-webui-lora-block-weight) | [LoRA Block Weight<br>(for reForge v2)](https://github.com/Panchovix/sd-webui-lora-block-weight-reforge) | LoRA強度をブロック単位で調整 |
| [NegPiP - Negative Prompt in Prompt](https://github.com/hako-mikan/sd-webui-negpip) | [SD Forge Negative Prompt in Prompt<br>(reForge)](https://github.com/Panchovix/sd-forge-negpip-reforge)  | ポジティブプロンプト内でのネガティブ効果 |
| [PNG Info Beautify](https://github.com/bluelovers/sd-webui-pnginfo-beautify) | ← | 画像情報表示の美化 |
| [Prompt All-in-One](https://github.com/Physton/sd-webui-prompt-all-in-one) | [Prompt All-in-One Neo](https://github.com/eduardoabreu81/sd-webui-prompt-all-in-one-neo) | プロンプト入力欄を改善 |
| [Weight Helper Extension](https://github.com/nihedon/sd-webui-weight-helper) | ← | LoRAの重みを視覚的に調整 |
| [Civitai Helper](https://github.com/zixaphir/Stable-Diffusion-Webui-Civitai-Helper) | [Civitai Helper<br>(for reForge v2)](https://github.com/Panchovix/Stable-Diffusion-Webui-Civitai-Helper) | CivitAIのモデルを閲覧、ダウンロード、管理 |
| [Localization ja\_JP](https://github.com/L4Ph/stable-diffusion-webui-localization-ja_JP) | ← | UIを日本語化 |
| [WD14 Tagger](https://github.com/hirorohi03/stable-diffusion-webui-wd14-tagger) | [reForge Tagger](https://github.com/Panchovix/sd-webui-reforge-tagger) | 画像を読み込みタグ付け |
| [TIPO-extension](https://github.com/KohakuBlueleaf/z-tipo-extension) | ← | キャラクターの詳細や要素のタグをプロンプトに追加 |

</div>
</details>

## 🖥️ 動作要件

<details>
<summary><b>クリックすると開きます</b></summary>
<div style="padding: 15px; border-radius: 8px; margin-top: 10px;">

- NVIDIA GPU（GeForce RTX 20/GTX 16シリーズ以降）の Windows PCであること
    - reForge は上記以外の GPU もサポートしていますが本作は未サポートです。
- 28GB 以上の空きストレージがあること
    - あくまで最低要件です。モデルや拡張機能を追加したり多くの画像を生成したりするにはより多くの容量が必要です。
- フォルダ名にスペースや特殊文字を含めないこと
- NVIDIA ドライバーのバージョンが580以上であること
- アバストなどの Windows Defender でないウィルスチェック無効化、VPN やプロキシの無効化が必要な可能性があります。
- その他は [Stable Diffusion WebUI reForge](https://github.com/Panchovix/stable-diffusion-webui-reForge) の動作要件に準じます。

</div>
</details>

## 🛠️ インストール方法

1.  [EasyReforgeInstaller.bat](https://github.com/hirorohi03/EasyReforge/raw/main/EasyReforge/EasyReforgeInstaller.bat?ver=1) を右クリックから保存します。
	- NVIDIA GPU の Windows PC、28GB 以上の空きストレージ、PC の管理者権限、アバストなどの Windows Diffender でないウィルスチェック無効化、VPN の無効化が必要です。
2. `C:/EasyReforge/` などの浅いパスのインストール先の **空フォルダ** で、`EasyReforgeInstaller.bat` をダブルクリックして実行します。
	- インストーラーを管理者として実行 **しないで** ください。
	- **`WindowsによってPCが保護されました`** と表示されたら、**`詳細表示`** から **`実行`** してください。
3. `reForge v2をインストールします。よろしいですか？ [y/n]（空欄なら y）` でv1かv2を選択します。
	- `n` か `N` を入力するとv1を、それ以外ならv2をインストールします。
4. `動作に必要なモデルなどをダウンロードします。よろしいですか？ [y/n]（空欄なら y）` で `Enter` します。
	- `n` か `N` を入力するとダウンロードをスキップします。インストール後、`Download\NoobAiEpsilonPred_Minimum.bat` で同じものをダウンロード可能です。
5. インストール先の `EasyReforge/vc_redist.x64.exe` で、`Microsoft Visual C++ Redistributable` をインストールします。

## 🚀 起動方法

インストール先にある以下いずれかのバッチを実行することでreForgeが起動します。
- `Reforge.bat`：起動オプションなしの標準設定でreForgeが起動します。
- `Reforge_Fast.bat`：sageattention等を有効にして起動します。画像生成時間が約10%削減します。

自分で自由に起動オプションを指定したい場合は、`Reforge_Fast.bat` を任意のファイル名でコピーして、ファイルの内容を書き換えて利用してください。コピーせずに既存のファイルの内容を書き換えて利用すると、EasyReforge-Next の更新時に巻き戻ってしまいます。

## 🔁 更新方法

`Update.bat` ですべてのコンポーネントを更新します。
- [EasyTools](https://github.com/Zuntan03/EasyTools)、EasyReforge-Next を更新します。
- reForge本体を更新します。
    - v1を利用している場合：v1（main-pre-newbackendブランチ）のまま更新します。
	- v2を利用している場合：v2（mainブランチ）のまま更新します。
- 各拡張機能を更新します。

編集したスタイルが巻き戻った場合は、`stable-diffusion-webui-reForge\sytles.csv` の横にある日付付きバックアップファイルからコピペして復元してください。

### v1とv2の切り替え

`Update_switch.bat` でv1とv2を切り替えて更新します（v2からv1に戻すことも可能です）。
- `変更する場合はすべて大文字で YES と入力してください。` で `YES` を入力してください。
- [インストールされる拡張機能](#-インストールされる拡張機能)のとおりv1とv2の間で拡張機能が変更・削除されます。変更・削除された拡張機能は `stable-diffusion-webui-reForge\extensions-backup` に移動されます。

### reForge本体のバージョン指定方法
<details>
<summary><b>クリックすると開きます</b></summary>
<div style="padding: 15px; border-radius: 8px; margin-top: 10px;">

2つのバッチでreForge本体のバージョンを指定／解除することができます。

reForge本体はリリースやバージョンタグを付けていないため、Gitの**コミットハッシュ値**で指定します。

- `EasyReforge\ReforgeVersionControl-Enable.bat`
reForge本体のコミットハッシュ値を入力して指定（入力内容の`EasyReforge\Reforge_Version.txt`が生成される）

- `EasyReforge\ReforgeVersionControl-Disable.bat`
reForge本体のバージョン指定を解除（`EasyReforge\Reforge_Version.txt`が削除される）

バージョンを変更する場合は `Update.bat` を実行してください。<BR>
reForge本体の**コミットハッシュ値**は、下図を参考にしてreForge本体の[mainブランチ](https://github.com/Panchovix/stable-diffusion-webui-reForge/commits/main/) (v2)、または[main-pre-newbackendブランチ](https://github.com/Panchovix/stable-diffusion-webui-reForge/commits/main-pre-newbackend/) (v1) のコミットログからコピー＆ペーストしてください。

![CommitHash](https://github.com/hirorohi03/EasyReforge/blob/main/Sample/Images_README/commit_hash.png)

</div>
</details>

## 🖼️ 使用方法

様々な使用方法はZuntan氏の[EasyReforge](https://github.com/Zuntan03/EasyReforge)のドキュメントをご覧ください。

## 📖 更新履歴

### 2026/12/27

- reForge v2のuvサポートを有効にしました。

### 2026/12/26

- reForge v2用の拡張機能を変更しました。
    - [SD Forge Negative Prompt in Prompt (reForge)](https://github.com/Panchovix/sd-forge-negpip-reforge)

### 2026/12/14

- reForge v2用の拡張機能を変更しました。
    - [Dynamic Prompts extension (for reForge v2)](https://github.com/Panchovix/sd-dynamic-prompts-reforge)
    - [reForge Tagger](https://github.com/Panchovix/sd-webui-reforge-tagger)
    - [TagComplete Neo](https://github.com/eduardoabreu81/sd-webui-tagcomplete-neo)
    - [Prompt All-in-One Neo](https://github.com/eduardoabreu81/sd-webui-prompt-all-in-one-neo)
        - Prompt All-in-Oneのお気に入りは`stable-diffusion-webui-reForge`の`extensions-backup\sd-webui-prompt-all-in-one\storage`に退避されています。必要に応じて`extensions\sd-webui-prompt-all-in-one-neo\storage`へコピーしてください。

### 2026/12/11

- reForge v2用の拡張機能を変更しました。
    - [LoRA Block Weight (for reForge v2)](https://github.com/Panchovix/sd-webui-lora-block-weight-reforge)

### 2026/12/10

- venv構築時に[TIPO-extension](https://github.com/KohakuBlueleaf/z-tipo-extension)用のllama-cpp-pythonをインストールするようにしました。

### 2026/12/9

- reForge v2に対応しました。

### 2026/11/29

- 追加
    - 新規インストールまたはvenv再構築時にuvを使うようにしました。
        - システムにuv 0.13.10以上がインストール済みの場合はそちらを利用します。
        - uv 0.13.10以上が未インストールの場合は、`EasyTools\uv\env` にキャッシュ等を含めてuv環境をセットアップします。
        - venv構築、およびPyTorch, SageAttention, triton-windows, requirements_versions.txtのインストールにuvを使用します。
        - reForge本体はuv非対応のため、reForgeによるPythonパッケージ操作はpipが使用されます。
- 更新
    - venvを新規構築または再構築する際のPythonのバージョンを3.10.11から3.12.16に更新しました。
        - 既存のvenvが存在する場合は何もしません。Pythonをバージョンアップしたい場合は手動で `stable-diffusion-webui-reForge\venv` を削除してからreForgeを起動してください。

### 2026/6/8

- ダークモード利用時に Enable Checker ([sd-webui-enable-checker](https://github.com/shirayu/sd-webui-enable-checker)) の背景色が明るく白文字が読みづらいという意見があったため、新規インストールまたは今回の更新以降に `Update.bat` した後の初回起動時にダークモードを利用している場合は、`Settings` > `Enable Checker` の `Use custom colors` を有効にして暗い色を変更するようにしました。
> [!IMPORTANT]
> Enable Checkerの色をダークモード用に変更すると、ライトモードでは逆に見えづらくなります。もしもダークモードからライトモードに変更した場合は `Use custom colors` のチェックを外してください

<details>
<summary><b>過去の更新履歴（クリックすると開きます）</b></summary>
<div style="max-height: 250px; overflow-y: auto; padding: 15px; border-radius: 8px; margin-top: 10px;">

### 2026/4/20

- [追加データのダウンロード](https://github.com/hirorohi03/EasyReforge/#%E8%BF%BD%E5%8A%A0%E3%83%87%E3%83%BC%E3%82%BF%E3%81%AE%E3%83%80%E3%82%A6%E3%83%B3%E3%83%AD%E3%83%BC%E3%83%89) のダウンロード先を civitai.com から civitai.red に変更しました。なおEasyReforgeリポジトリで関係するのはコメントのみであり、主処理はEasyToolsリポジトリにあります。
- Civitai から削除されているモデルのダウンロードバッチを削除しました。
	- Download\Lora\Illu_Char\Takopī_no_Genzai.bat
	- [Download\Lora\NoobE_Char\Medalist_v10.bat](https://civarchive.com/models/1198597?modelVersionId=1349662)
	- [Download\Lora\NoobE_Style\DoujinshiBooba.bat](https://civarchive.com/models/142674)
	- [Download\Stable-diffusion\NoobE\plumMix_v10.bat](https://civarchive.com/models/1575671?modelVersionId=1783043)
	- [Download\VAE\Sdxl\AaaAnime_v15.bat](https://civarchive.com/models/888145?modelVersionId=1042046)

### 2026/4/6

- 既存の `wd14-tagger` は、`protobuf` というPythonライブラリに対するバージョン要求がreForgeの要求と不整合になっており、`Update.bat` 実行時などにエラーメッセージが出力されていたため、hirorohi03が修正した [`wd14-tagger`](https://github.com/hirorohi03/stable-diffusion-webui-wd14-tagger)に変更しました。
	- 既に不整合になっているPythonライブラリは自動で回復しませんので、[更新のトラブルシューティング](https://github.com/hirorohi03/EasyReforge/wiki/%E3%83%88%E3%83%A9%E3%83%96%E3%83%AB%E3%82%B7%E3%83%A5%E3%83%BC%E3%83%86%E3%82%A3%E3%83%B3%E3%82%B0#%E6%9B%B4%E6%96%B0%E3%81%AE%E3%83%88%E3%83%A9%E3%83%96%E3%83%AB%E3%82%B7%E3%83%A5%E3%83%BC%E3%83%86%E3%82%A3%E3%83%B3%E3%82%B0)に記載のとおり、`venv` を削除＆再作成してください。
	- `venv` は7GB以上のサイズがあるため削除＆再作成には相応の時間を要します。削除＆再作成ではなく個別に不要なPythonライブラリを削除して修正する場合は`Reforge_Activate.bat`を実行して開くコマンドプロンプトで以下のコマンドを実行した後に `Update.bat` を実行してください。
```
pip uninstall deepdanbooru
pip uninstall tensorflow
pip uninstall opencv_python_headless
```

### 2026/4/5

- 不具合が発生した場合などのために、`EasyReforge\ReforgeVersionControl-Enable.bat` と `EasyReforge\ReforgeVersionControl-Disable.bat` でreForgeのバージョン指定と解除、`Update.bat`で指定したバージョンに変更できるようにしました。

### 2026/4/3

- [Stable Diffusion WebUI Forge - Neo](https://github.com/Haoming02/sd-webui-forge-classic)からのSpectrum Integrated ([sd_forge_spectrum](https://github.com/Haoming02/sd-webui-forge-classic/tree/ae4e34e2fcf38eb64f77892bdc941b2444e5eaf3/extensions-builtin/sd_forge_spectrum))の流用をやめ、拡張機能の[sd-webui-forge-spectrum](https://github.com/hirorohi03/sd-webui-forge-spectrum)を追加しました。
	- 既にインストール済みのSpectrum Integratedは自動で削除されませんので、不要な場合はユーザー自身でエクスプローラー等を使ってstable-diffusion-webui-reForge\extensions-builtin\sd_forge_spectrumをフォルダごと削除してください。
	- [sd-webui-forge-spectrum](https://github.com/hirorohi03/sd-webui-forge-spectrum)は品質が低いという報告もありますので、気になる場合はSpectrum Integratedを残しておくか、既にSpectrum Integratedを削除してしまった場合は[sd-webui-reforge-spectrum](https://github.com/wai55555/sd-webui-reforge-spectrum)を試してみてください。

### 2026/3/26

- 環境によってはsageattention有効時に黒画像しか生成されないという報告があったため、`Reforge.bat` の起動オプションを削除しました。sageattentionを有効にしたい場合は `Reforge_Fast.bat` を使用するか、 [起動方法](https://github.com/hirorohi03/EasyReforge/#起動方法)を参考に、ユーザー自身で起動バッチを作成して使用してください。

### 2026/3/24

- 初回リリース。

</div>
</details>

## ⚠️ 既知の制限事項

- 2026年12月7日～12月9日18時に新規インストールまたは `Update.bat` で更新された場合は、EasyReforgeがv2に未対応のままreForge本体がv2になっています。
  - 既存の `Update.bat` で更新するとまずEasyReforgeがv2対応版に更新され、続けてreForge本体をv2として更新します。
        - 不整合のため途中で終了する可能性があります。
        - 途中で終了した場合は一度 `Reforge.bat` 等でreForgeを起動してから再度 `Update.bat` を実行すると整合状態になると思います。
    - venvがPython 3.10の場合はv2では非推奨です。
        - v2のまま使用する場合：エクスプローラー等で一旦 `stable-diffusion-webui-reForge\venv` を削除してください。
        - v1に戻す場合：`Update_switch.bat` でv1に切り替えてください。
- Civitai掲載モデル用ダウンロードバッチのエラー
    - `[ERROR]` メッセージが出力されることがありますがCivitaiが不安定なためだと思われます。最終的に `(OK):download completed.` と出力されればダウンロードは成功しているはずです。
    - 念のため同じダウンロードバッチを再実行してください。ダウンロードが失敗していた場合は途中から再開され、成功していた場合はダウンロードは実行されず完了します。

## 📞 問い合わせ

本作について分からないこと・不具合・要望がありましたら極力 [Issues](https://github.com/hirorohi03/EasyReforge/issues) にてお問い合わせください。軽い質問や要望であれば [X](https://x.com/hirorohi003) や [noteの質問箱](https://note.com/qa/hirorohi03) でも結構です。
- reForge本体、拡張機能、その他の各ソフトウェア、モデルそのものに関するものはそれぞれの配布元にお問い合わせ願います。
    - 分かるものはお答えするかもしれませんが、基本的には無視するかクローズします。
    - 逆に本作について、他の開発者へのお問い合わせはおやめください。
- 不具合連絡については以下を守るようお願いします。
    - 本作固有のパッケージング由来の問題なのか、各ソフトウェア由来の問題なのか、可能な限り切り分けをお願いします。
    - どのような環境で、どのような操作をして、どのような現象が発生したのかや、出力されているエラーメッセージ等をお知らせください。

## 🤝 開発・クレジット

- **WebUI**: [Stable Diffusion WebUI reForge](https://github.com/Panchovix/stable-diffusion-webui-reForge) および拡張機能プロジェクト
- **謝辞・コード引用**: 本プロジェクトは、**Zuntan氏**（[@Zuntan03](https://github.com/Zuntan03)）の開発された [EasyReforge](https://github.com/Zuntan03/EasyReforge) および [EasyTools](https://github.com/Zuntan03/EasyTools) のコードを数多く利用・参考にさせていただいております。素晴らしい成果物を公開されている氏に深く感謝申し上げます。

- **開発元**: [hirorohi03](https://github.com/hirorohi03)

## ⚖️ 免責事項・ライセンス

本ツールは各上流リポジトリおよびモデルのライセンス（CreativeML Open RAIL-M、MIT License等）に準拠します。ツール自体の利用に伴ういかなるトラブルについても、開発者は責任を負いかねますのであらかじめご了承ください。

---
以降は基本的にオリジナルのEasyReforgeのドキュメントの内容です。<BR>
インストールバッチなど混同が起きそうなリンクのみ宛先を当リポジトリに変更してあります。

---
# EasyReforge

[reForge](https://github.com/Panchovix/stable-diffusion-webui-reForge) でお手軽に高速画像生成する EasyReforge です。  
[NoobAi](https://civitai.com/models/833294) の Epsilon-Prediction 版 ( **NoobE** ) と V-Prediction 版 ( **NoobV** ) を主に扱います。

- ワンクリックインストール
- Geforce RTX 3060 VRAM 12GB で FullHD を 10秒で生成するプリセット
- 便利な拡張機能一式を組み込み
- Civitai キー設定でモデル・LoRA・Wildcard・ADetailer モデルなどリソース一式をダウンロード

わからないことや不具合や要望がありましたら、 [@Zuntan03](https://x.com/Zuntan03) や [Issues](https://github.com/Zuntan03/EasyReforge/issues) にお知らせください。

## インストール方法

1.  [EasyReforgeInstaller.bat](https://github.com/hirorohi03/EasyReforge/raw/main/EasyReforge/EasyReforgeInstaller.bat?ver=1) を右クリックから保存します。
	- NVIDIA GPU の Windows PC、20GB 以上の空きストレージ、PC の管理者権限、アバストなどの Windows Diffender でないウィルスチェック無効化、VPN の無効化が必要です。
2. `C:/EasyReforge/` などの浅いパスのインストール先の **空フォルダ** で、`EasyReforgeInstaller.bat` をダブルクリックして実行します。
	- **`WindowsによってPCが保護されました` と表示されたら、`詳細表示` から `実行` します。**
3. `動作に必要なモデルなどをダウンロードします。よろしいですか？ [y/n]（空欄なら y）` で `Enter` します。
4. インストール先の `EasyReforge/vc_redist.x64.exe` で、`Microsoft Visual C++ Redistributable` をインストールします。
5. インストールが問題なく終了したら [使い方](https://github.com/Zuntan03/EasyReforge/#使い方) へ。

**インストールで問題が発生したら『[インストールのトラブルシューティング](https://github.com/Zuntan03/EasyReforge/wiki/%E3%83%88%E3%83%A9%E3%83%96%E3%83%AB%E3%82%B7%E3%83%A5%E3%83%BC%E3%83%86%E3%82%A3%E3%83%B3%E3%82%B0#%E3%82%A4%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB%E3%81%AE%E3%83%88%E3%83%A9%E3%83%96%E3%83%AB%E3%82%B7%E3%83%A5%E3%83%BC%E3%83%86%E3%82%A3%E3%83%B3%E3%82%B0)』へ。**

## 使い方

解説いただいた記事

- [新環境構築にEasyReforge 使ったから自動的に入るやつ全部解説する](https://note.com/kagami_kami/n/n79f46bc6147b)

|![](https://raw.githubusercontent.com/wiki/Zuntan03/EasyReforge/Sample/CheatSheet/Reforge_00_Basic.webp)|![](https://raw.githubusercontent.com/wiki/Zuntan03/EasyReforge/Sample/CheatSheet/Reforge_02_VPred.webp)|
|:-:|:-:|
|![](https://raw.githubusercontent.com/wiki/Zuntan03/EasyReforge/Sample/CheatSheet/Txt2ImgInpaint.webp)|![](https://raw.githubusercontent.com/wiki/Zuntan03/EasyReforge/Sample/CheatSheet/Reforge_01_Tipo.webp)|
|![](https://raw.githubusercontent.com/wiki/Zuntan03/EasyReforge/Sample/CheatSheet/TipoWildcard.webp)|![](https://raw.githubusercontent.com/wiki/Zuntan03/EasyReforge/Sample/CheatSheet/TipoWildcardMulti.webp)|
|![](https://raw.githubusercontent.com/wiki/Zuntan03/EasyReforge/Sample/CheatSheet/FramePlanner.webp)|![](https://raw.githubusercontent.com/wiki/Zuntan03/EasyReforge/Sample/CheatSheet/NoobInpaint.webp)|
|![](https://raw.githubusercontent.com/wiki/Zuntan03/EasyReforge/log/2507/anytest.webp)||

### 基本操作

- EasyReforge インストール先にある `Reforge.bat` で起動します。
	- 右側の `Generate` ボタンで画像を生成します。
		- 画像は `OutputReforge\txt2img-images` に保存されます。
			- `InfiniteImageBrowsing.bat` で生成した画像を確認できます。
	- プロンプト欄に入力するタグは [Danbooru](https://danbooru.donmai.us/) の左上にある `Search` 欄で、**日本語で検索して調べます** 。
	- `Generate` ボタン下のスタイル設定欄で `DMD2[4]: LCM, SGM Uniform 📋↙` を選択して `📋` と `↙` で基本的な設定を適用できます。
		- **Latent 系 Hires. fix x1.5 の利用が前提のプリセットです。**
		- プロンプト末尾の safe は TIPO 用のレーティング指定です。  
		TIPO を利用しない場合は削除してください（金庫が生成される場合があります）。
		- 高速化 LoRA なしの通常の設定を利用したい場合は `Normal[28+]: Euler a, Normal 📋↙️` を適用します。
	- プロンプト入力欄下の `TIPO` を開いて `Enabled` を有効にすると、入力済みのプロンプトから関連するプロンプトを追加して生成します（NSFW で特に強力です）。
		- 評価の高い NSFW を試すには `safe` を `explicit` に書き換えます。
	- 画像生成で問題が発生したら『[画像生成のトラブルシューティング](https://github.com/Zuntan03/EasyReforge/wiki/%E3%83%88%E3%83%A9%E3%83%96%E3%83%AB%E3%82%B7%E3%83%A5%E3%83%BC%E3%83%86%E3%82%A3%E3%83%B3%E3%82%B0#%E7%94%BB%E5%83%8F%E7%94%9F%E6%88%90%E3%81%AE%E3%83%88%E3%83%A9%E3%83%96%E3%83%AB%E3%82%B7%E3%83%A5%E3%83%BC%E3%83%86%E3%82%A3%E3%83%B3%E3%82%B0)』へ。
- **起動時の設定状態は `Settings` の左下にある `Other` - `Defaults` で変更できます。**
	- `View changes` で変更内容を確認して、`Apply` で保存します。
	- 設定がよくわからなくなったら `stable-diffusion-webui-reForge/` にある `config.json`, `ui-config.json`, `styles.csv` を退避してから `EasyReforge.bat` を実行すると、初期状態にリセットします。
- VRAM の少ない GPU では画面左下の `Never OOM Integrated` を有効にして、`Low VRAM` などを指定すると動作が快適になる可能性があります。
- UI の日本語併記を止めるには `Settings` にある `Bilingual Localization` の `Localization file` を `None` にして、`Apply settings` と `Reload UI` をしてください。
- 起動時にコマンドラインオプションを指定したい場合は `Reforge_ArgSample_DarkTheme.bat` をコピーして、ファイル内の `--theme dark` を書き換えます。
- **`Update.bat` で EasyReforge を更新します。**
	- 更新で問題が発生したら『[更新のトラブルシューティング](https://github.com/Zuntan03/EasyReforge/wiki/%E3%83%88%E3%83%A9%E3%83%96%E3%83%AB%E3%82%B7%E3%83%A5%E3%83%BC%E3%83%86%E3%82%A3%E3%83%B3%E3%82%B0#%E6%9B%B4%E6%96%B0%E3%81%AE%E3%83%88%E3%83%A9%E3%83%96%E3%83%AB%E3%82%B7%E3%83%A5%E3%83%BC%E3%83%86%E3%82%A3%E3%83%B3%E3%82%B0)』へ。

### 追加データのダウンロード

- `Settings` の左上 `Search...` 欄に `api` と入力すると `[Wiki] API key for authenticating with Civitai.` の設定が表示されます。  
	- [Wiki](https://github.com/zixaphir/Stable-Diffusion-Webui-Civitai-Helper/wiki/Civitai-API-Key) のリンク先をブラウザで翻訳して、内容にそって API Key を取得して、この設定欄にコピペしてから上の `Apply settings` で保存します。
- Civitai キーを設定したら `NoobAiEpsilonPred_StandardModels.bat` でモデルなどを一式ダウンロードします。
	- モデルのダウンロードが不要な場合は `NoobAiEpsilonPred_Standard.bat` を実行します。
- 追加データをダウンロードするとキャラやスタイルのワイルドカードが使えます。
	- `__NsfwPony/char__`: キャラワイルドカード
	- `__Booru1girl__`: 女性のみキャラワイルドカード
	- `__MixedStyle__`: 混合スタイルワイルドカード
	- `<lora:NoobEStylesDump:1> __NoobEStylesDump__`: スタイル LoRA とトリガーワイルドカード。V-Pred なら NoobE を NoobV にします。
	- `<lora:NoobEStylesCollection:1> __NoobStylesCollection__`: スタイル LoRA とトリガーワイルドカード。V-Pred なら NoobE を NoobV にします。
- `Download/` 直下の `bat` では追加データを一式ダウンロードできます。
	- `NoobAiEpsilonPred`, `NoobAiVPred`: [NoobAi](https://civitai.com/models/833294) の Epsilon-Prediction 版、V-Prediction 版の関連ファイルをダウンロードします。最初は扱いが簡単な `NoobAiEpsilonPred` がオススメです。
	- `Minimum`: 画像生成ができる最低限の関連ファイルをダウンロードします。`Minimum` のみ、下記の Civitai キー設定をしなくてもダウンロードできます。
	- `Standard`: `Minimum` に加えて、モデル以外の標準的な関連ファイルをダウンロードします。LoRA や ADetailer 検出モデルや Wildcard など、容量に対して効果が大きいモノが多いため、Civitai キーを登録してのダウンロードを推奨します。
	- `StandardModels`: `Standard` に加えて、合計 100GB 以下の定番オススメモデルをダウンロードします。
	- `All`: すべての関連ファイルをダウンロードします。
	- サブフォルダの `bat` で個別のダウンロードもできます。
	- モデルや LoRA は日々新しいモノが公開されますので、[Civitai](https://civitai.com/) で気になったモノを `Civitai Helper` でダウンロードしたり、`Civitai Helper Browser` で直接ダウンロードしてください（Civitai キー設定が必要）。

### 他の環境とのリソース共有

- モデルや LoRA は `Model/` 以下に保存します。
- 各サブフォルダの `LinkInput.bat` と `LinkOutput.bat` でモデルや LoRA を共有できます。
	- EasyReforge から他の環境のモデルや LoRA を参照したい場合は、`LinkInput.bat` を実行してください。
	- EasyReforge のモデルや LoRA を他の環境から参照したい場合は、`LinkOutput.bat` を実行してください。

### V-Prediction を試す

**NoobAI の V-Prediction 版は開発中です。**  
**現時点では V-Prediction & ZTSNR に対応した高速化 LoRA も存在しないため、強引な対応により品質が落ちています（が、その代わりに 3060 で FullHD を 10秒で生成できます）。**

[追加データのダウンロード](https://github.com/hirorohi03/EasyReforge/#追加データのダウンロード) で Civitai キーを設定してから、`Download/` にある `NoobAiVPred_StandardModels.bat` で V-Pred のモデルや LoRA をダウンロードします。

1. 左下にある `Advanced Model Sampling for reForge` を開いて `Enable Advanced Model Sampling` を有効にします。
	- V-Pred や ZTSNR 自動判定機能は派生モデルで正常に動作しない場合があるようですのでご注意ください。
1. `DMD2[4+]: Euler a CFG++, Beta 📋↙` を選択して、`📋` と `↙` で適用します。
	- モデルによっては `DMD2[4]: LCM, SGM Uniform 📋↙` の設定のままでも生成できます。
2. `__Booru1girl__ official logo, upper body` や `__NsfwPony/char__ official logo, upper body` で生成すると、ロゴなどで学習精度の高さを確認できます。

E-Pred に戻すときも同様です。

1. `DMD2[4]: LCM, SGM Uniform 📋↙` を選択して、`📋` と `↙` で適用します。
1. 左下にある `Advanced Model Sampling for reForge` を開いて `Enable Advanced Model Sampling` を無効にします。

- **更新で編集したスタイルが巻き戻った場合は、`stable-diffusion-webui-reForge\sytles.csv` の横にある日付付きバックアップファイルからコピペして復元してください。**

#### [EasyReforgeの更新内容](https://github.com/hirorohi03/EasyReforge/wiki/EasyReforge%E3%81%AE%E6%9B%B4%E6%96%B0%E5%86%85%E5%AE%B9)（参考画像もこちらにあります。）

## ドキュメント

- [トラブルシューティング](https://github.com/hirorohi03/EasyReforge/wiki/%E3%83%88%E3%83%A9%E3%83%96%E3%83%AB%E3%82%B7%E3%83%A5%E3%83%BC%E3%83%86%E3%82%A3%E3%83%B3%E3%82%B0)
- [EasyReforgeの更新内容](https://github.com/hirorohi03/EasyReforge/wiki/EasyReforge%E3%81%AE%E6%9B%B4%E6%96%B0%E5%86%85%E5%AE%B9)

## ライセンス

このリポジトリの内容は [MIT License](./LICENSE.txt) です。
