# 如何编译汉化

## 步骤零：环境准备（概览）

这里记载了编译汉化版 ROM 需要的依赖环境，有经验的用户可以自行安装相关依赖。

### Windows：
- 需要一个 Linux 环境。Windows 10 或以上推荐使用 [WSL](https://learn.microsoft.com/zh-cn/windows/wsl/install)（Windows Subsystem for Linux）。使用 WSL 的情况下，步骤和 Linux 环境下相同。
- 纯 Windows 环境下亦可以使用 [SnDream/rgbds-ws](https://github.com/SnDream/rgbds-ws) ，将完整的本仓库克隆到该环境中的 home 目录，再配合本仓库内的 _prepare-win32.sh 进行编译。该环境具体使用方法请参考 [SnDream/rgbds-ws](https://github.com/SnDream/rgbds-ws) 提供的使用教程。arm64 版 Windows 在该环境下为 x86_64 转译运行。

### macOS 和 Linux：
- git 和 make
- [原版 RGBDS 1.0.4](https://github.com/gbdev/rgbds/releases/tag/v1.0.4)（安装方式和从源代码编译时所需的依赖见 [官方说明](https://rgbds.gbdev.io/install/)）
-  python3 和 pip3
-  openpyxl

## 步骤一：安装环境
### Linux (以 Ubuntu 为例）：
- 更新源：

	```
	sudo apt update
	```
	
- 安装所需依赖：

	```
	sudo apt install git make gcc python3-pip
	```
	
- 安装 openpyxl，用于读取汉化 Excel 文件。
	
	```
	sudo pip3 install openpyxl
	```
	
- 安装 RGBDS 1.0.4：从 [v1.0.4 发布页](https://github.com/gbdev/rgbds/releases/tag/v1.0.4)获取适合系统架构的安装包，按照 [RGBDS 官方安装说明](https://rgbds.gbdev.io/install/)安装；没有适用安装包时，按官方说明从 v1.0.4 源代码编译。发行版软件包的版本可能不同，请安装后运行 `rgbasm --version` 确认是 1.0.4。
		
### macOS：
- 安装 Xcode Command Line Tools，如果安装了 Xcode ，可以跳过这个步骤。
	
	```
	xcode-select --install
	```
	
- 安装 [Homebrew](https://brew.sh) 包管理器，以用来安装其他软件。
	
	```
	/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
	```

	- 如果已经安装过 [Homebrew](https://brew.sh) 包管理器，更新源。
	
		```
		brew update
		```

- 如果系统低于 macOS Ventura，还需要安装 python3。此操作会自动安装 pip3。
	
	```
	brew install python@3
	```

- 安装 openpyxl，用于读取汉化 Excel 文件。
	
	```
	pip3 install openpyxl
	```
	
- 安装 RGBDS 1.0.4：从 [v1.0.4 发布页](https://github.com/gbdev/rgbds/releases/tag/v1.0.4)获取适合 Mac 架构的安装包，并按照 [RGBDS 官方安装说明](https://rgbds.gbdev.io/install/)安装；也可以按官方说明从 v1.0.4 源代码编译。安装后运行 `rgbasm --version` 确认是 1.0.4。
		



## 步骤二：编译ROM

### macOS 和 Linux

- 克隆代码仓库：

	```
	git clone https://github.com/TomJinW/pokeredCHS && cd pokeredCHS
	```
	
- 切换分支：
	- 要编译「宝可梦版 红·蓝」：

		```
		git checkout CHS_Mod
		```
		
	- 要编译仿日版「精灵宝可梦版 红·绿·蓝」：（注意大小写）

		```
		git checkout CHS_MOD_RGB
		```

- 添加运行权限并运行：

	```
	chmod +x _prepare.command && ./_prepare.command
	```

	- 脚本会创建一个 buildRB(宝可梦红·蓝) 或 buildRGB (精灵宝可梦红·绿·蓝) 文件夹，会自动把代码复制到 buildRB/buildRGB 文件夹，脚本还会自动把汉化更改应用到 buildRB/buildRGB 文件夹中，并在 buildRB/buildRGB 文件夹中进行编译。

	- 最后看到「done」说明一切完成。

### 首次编译完成之后：

- 可以直接在 buildRB/buildRGB 文件夹里修改需要的部分并运行 make 来重新编译游戏，汉化版的修改已经应用于 buildRB/buildRGB 文件夹，所以可以不需要再运行 _prepare.command：

	```
	cd buildRB # 宝可梦 红·蓝
	cd buildRGB # 精灵宝可梦红·绿·蓝
	make
	```

## 查看编译 ROM

- 编译好的ROM的文件存档如图所示：

```
pokeredCHS/buildRB (宝可梦红·蓝)
│   Makefile
│   ...    
└───roms
│   └───rb （宝可梦版 红·蓝）
│ 	│ 	  pokered.gbc 			（宝可梦 红）
│ 	│ 	  pokered_vc.gbc		（宝可梦 红 VC修正版）
│ 	│ 	  pokered_debug.gbc		（宝可梦 红 Debug版）
│ 	│ 	  pokered.patch			（宝可梦 红 VC用补丁）
│ 	│ 	  pokeblue.gbc 			（宝可梦 蓝）
│ 	│ 	  pokeblue_vc.gbc		（宝可梦 蓝 VC修正版）
│ 	│ 	  pokeblue_debug.gbc		（宝可梦 蓝 Debug版）
│ 	│ 	  pokeblue.patch		（宝可梦 蓝 VC用补丁）

pokeredCHS/buildRGB (精灵宝可梦红·绿·蓝)
│   Makefile
│   ...    
└───roms
│   └───rgb （精灵宝可梦版 红·绿·蓝）
│ 	│ 	  pokered.gbc			（精灵宝可梦 红）
│ 	│ 	  pokered_vc.gbc		（精灵宝可梦 红 VC修正版）
│ 	│ 	  pokered_debug.gbc		（精灵宝可梦 红 Debug版）
│ 	│ 	  pokered.patch			（精灵宝可梦 红 VC用补丁）
│ 	│ 	  pokegreen.gbc			（精灵宝可梦 绿）
│ 	│ 	  pokegreen_vc.gbc		（精灵宝可梦 绿 VC修正版）
│ 	│ 	  pokegreen_debug.gbc		（精灵宝可梦 绿 Debug版）
│ 	│ 	  pokegreen.patch		（精灵宝可梦 绿 VC用补丁）
│ 	│ 	  pokeblue.gbc			（精灵宝可梦 蓝）
│ 	│ 	  pokeblue_vc.gbc		（精灵宝可梦 蓝 VC修正版）
│ 	│ 	  pokeblue_debug.gbc		（精灵宝可梦 蓝 Debug版）
│ 	│ 	  pokeblue.patch		（精灵宝可梦 蓝 VC用补丁）
└───────
```
	
- VC修正版 ROM 是生成 VC 补丁的副产物，无法在 3DS VC 中实现各种功能，**请务必不要在 3DS VC 中直接使用 VC 修正版 ROM，一定要使用原版 ROM + VC .patch 补丁。**
	
	
	


## GBC 彩色移植

本节针对 `CHS_MOD_RGB` 分支。移植来源为 `pokered-gbc` 提交 `c1a3b6c5`，以该仓库 `origin/pokered` 提交 `fbcf7d0e` 为参考提取彩色改动，接入汉化基线 `e47a1e5b`。

### 构建入口与产物

```sh
bash _prepare.command
```

仍由 `src/` 和 `src/xlsx/` 生成 `buildRGB/`，再编译红、绿、蓝的普通版、调试版和 VC 派生 ROM。不要直接在 `buildRGB/` 修改长期维护的源码。脚本遇到导入或编译错误会立即停止，避免复制旧 ROM。默认并行编译数为 4，可通过 `JOBS=2 bash _prepare.command` 调整。

- 普通版：`buildRGB/pokered.gbc`、`buildRGB/pokegreen.gbc`、`buildRGB/pokeblue.gbc`。
- 调试版：上述名称加 `_debug`，在标题画面按住 Select 进入调试菜单。
- 整理后的产物：`buildRGB/roms/rgb/`，默认工具模式使用 `.1.gbc` / `.1.patch` 后缀。
- 所有 ROM 均为 2 MiB、MBC3+RAM+BATTERY、32 KiB SRAM，设置为 GBC 专用。

### 移植适配

- `src/color/` 实现地图、精灵、战斗、菜单、动画和调色板刷新；第二世代风格的界面和训练家资源位于 `gfx/gs/`、`gfx/gstrainers/`。
- 中文字库、输入法、中文标题、字符编码和文本排版继续采用 CHS 实现；图像升级不替换中文资源。
- CHS 的跨银行调用入口从 `rst $00` 调整到 `rst $18`，给彩色地图更新保留入口；中断包装器保存并恢复 ROM/WRAM 银行。
- 经验条使用显存 bank 1 的 `$50–$58` 图块，已捕获标记使用 `$59`。这些编号避开 CHS 的 `$80–$eb` 动态字形缓存，防止菜单备份恢复时被误当成中文字符。
- 新增经验条工作变量位于原有存档数据范围之后。SRAM 符号及队伍、主数据、盒子数据的 WRAM 起止地址与汉化基线一致。
- 绿版增加独立菜单颜色，训练家图像通过符号定位银行，MissingNo 的替代图像也使用新的图像银行。

### 切换 Gen 1 / Gen 2 图像

默认 `GEN_2_GRAPHICS=1`，红／绿／蓝分别使用金／银／水晶素材。可直接通过环境变量切换，无需编辑源码：

```sh
GEN_2_GRAPHICS=0 bash _prepare.command  # 第一世代原版图像
GEN_2_GRAPHICS=1 bash _prepare.command  # 金银水晶图像（默认）
```

两种模式均输出到 `buildRGB/`，后一次构建会覆盖该目录下同名 ROM；需要同时保留时请先复制产物。该开关也可通过 `src/includes.asm` 的默认值设置；环境变量优先。使用 `_prepare.command` 会强制重建所有目标，避免切换后复用另一模式的对象文件。

Gen 1 模式仍为彩色 GBC 游戏，使用原版训练家、战斗 HUD 和放大的背面图，不显示 Gen 2 经验条。红绿版正面图来自 `gfx/pokemon/front_rg/`，蓝版来自 `gfx/pokemon/front/`，共用 `gfx/pokemon/back/`；各版基础数据读取对应正面图的尺寸。已分别验证两种模式的三版普通／调试／VC 构建，以及三版新游戏、存档和战斗流程；CI 同时覆盖两种模式。

### 宝可梦图像的版本分配

- 红版使用 `src/gfx/pokemon/gs_pokemon/<种类>/front_gold.png`，绿版使用同目录的 `front_silver.png`；两版共用金银的 `back.png`。
- 蓝版使用 `src/gfx/pokemon/crystal_pokemon/<种类>/front.png` 和 `back.png`。正面 PNG 已裁成一张静态图，不包含动画帧。
- 水晶静态帧依据参考仓库 `pokecrystal/engine/gfx/load_pics.asm` 的 `_GetFrontpic` / `PadFrontpic` 和 `pokecrystal/tools/pokemon_animation_graphics.c` 的 `write_graphics`：第一张方形帧原样放在解压数据开头，静态加载只取这一帧。对应输入 PNG 最上方的 `宽 × 宽` 区域；动画结束时 `PokeAnim_DeinitFrames` 恢复基础图。
- 两个素材目录仅保留第一代 151 种所需的 755 张 PNG（每种金银 3 张、水晶 2 张）。PNG 用四级灰度保存原来的调色板索引，继续使用游戏内物种调色板；没有按彩色图片亮度重新排序颜色。
- 已移除旧的 `gsfront`、`gsback`，以及导入素材中的第二代宝可梦、动画数据和预编译文件。`front`、`front_rg`、`back` 已从 Git 恢复，供 Gen 1 模式使用。博物馆的两张化石图片保留在 `src/gfx/fossils/`。
- `gfx/pics.asm` 和物种基础数据按编译版本同时选择图像与尺寸，MissingNo 的占位图也随版本使用对应的超音蝠图像。`_prepare.command` 会生成各版本的压缩图像，无需参考仓库参与构建。

### 黑白 Game Boy 提示

提示图片为 `src/gfx/splash/dmg_notice.png`，由 `src/tools/generate_dmg_notice.py` 提取现有 DFS 中文字库和英文图块生成。需要调整文字时修改脚本并运行 `python3 src/tools/generate_dmg_notice.py`（需要 Pillow），然后执行 `_prepare.command`。正常构建直接使用 PNG，不依赖中文动态字库初始化，原提示音流程保留。

### 自动验证

在独立 Python 环境安装 `pyboy==2.7.0` 和 `Pillow` 后运行：

```sh
for version in red green blue; do
  python tests/color_smoke.py "buildRGB/poke${version}.gbc" "/tmp/color-${version}"
  python tests/color_dmg_smoke.py "buildRGB/poke${version}.gbc" "/tmp/dmg-${version}"
  python tests/color_battle_smoke.py "buildRGB/poke${version}_debug.gbc" "/tmp/battle-${version}"
done
```

测试使用临时 SRAM，不读取或覆盖玩家存档，输出截图和 JSON 报告。 `tests/color_pc_smoke.py` 使用调试队伍和临时盒子数据，覆盖 PC 寄放／取出列表中反复查看能力再返回，逐像素检查前三个名字，并检查退出列表后恢复地图调色板。基础测试通过真实按键流程覆盖中文开场、命名、上下楼、进入真新镇、保存和重新启动读档。战斗测试覆盖调试战斗、队伍列表、两页能力界面、击败对手和经验条；为稳定触发胜利，会把内置调试招式槽设置为冲浪，并检查经验条显存数据和颜色属性。

本次本地验证使用 RGBDS 1.0.4、PyBoy 2.7.0：

- 三个版本的普通版、调试版、VC 派生 ROM 和补丁均构建成功；另在不含已有构建产物的临时目录完成完整构建。
- 普通版和 VC 派生 ROM 与临时干净构建逐字节一致。调试版保留原导入工具生成的构建日期/时间，因此不同时间构建的调试 ROM 校验值可能不同。
- 三个版本通过上述模拟器测试；从未彩色化汉化基线新建的一份存档可在彩色红版加载。

尚未完成全剧情通关、双机联机、真机及 3DS VC 验证。VC 补丁生成成功仅说明构建链路有效，不代表已验证 3DS 无线联机或平台兼容性。


### 中文静态字形的 GBC 配色检查

检查了 `src/` 中全部 41 处有效 `DFSStaticize` 调用（不含注释），以及这些界面离开或恢复画面时的配色路径。此次检查针对临时图块的配色与 VRAM bank 属性，不代表所有游戏流程都做过完整实机测试。

| 使用位置 | 调用数 | 配色及恢复方式 |
| --- | ---: | --- |
| Bill 的 PC | 1 | `$31–$60` 临时名字使用文字色板；回到 PC 主菜单时恢复默认地图色板。已做寄放／取出往返测试。 |
| 中文命名输入法 | 12 | 修复：`SetPal_NameEntry` 先调用 `SetPal_Generic` 初始化纯文字背景，避免沿用地图色板或经验条的 bank 1 属性。退出时原流程调用默认色板命令。 |
| 图鉴列表与详情 | 14 | 列表使用 Generic，详情使用按屏幕位置分配的 Pokedex 色板；返回列表重建配色，退出图鉴恢复默认色板及地图图块。 |
| 队伍名字／学习标记 | 2 | 绘制完成后加载按屏幕位置分配的 PartyMenu 色板；返回地图恢复默认色板及图块。 |
| 主菜单存档信息 | 5 | 使用 Generic 背景配色，进入游戏时加载地图配色。 |
| 个人 PC | 2 | 临时图块为 `$60–$73`，位于默认文字配色范围。 |
| 商店 | 1 | 临时图块从 `$60` 开始，位于默认文字配色范围。 |
| 图鉴证书 | 1 | 展示前加载 Generic；关闭时恢复默认色板及地图数据。 |
| 交换名单 | 2 | 名单绘制入口将全部 256 个图块设为文字配色；查看能力后重新绘制名单，包含该初始化。 |
| 战斗升级名字 | 1 | 使用按屏幕位置分配的战斗配色；保存名字的位置不在经验条或捕获标记的 bank 1 区域。 |

除已修复的 PC 和命名界面外，上表其余路径的源码检查未发现同类配色遗漏。交换流程本次仅做源码检查，未进行双机联机测试。

`tests/color_naming_smoke.py` 覆盖地图环境及实际捕获后的命名流程：输入拼音 A，验证候选字为黑白、背景全部使用 bank 0，并检查退出时恢复地图／战斗属性。与 PC 回归测试一样，使用临时 SRAM，不修改玩家存档；CI 在红／绿／蓝和两种图像模式下运行。


### AP 队伍菜单切换对照

退出队伍菜单改由 `RestoreScreenAfterPartyMenu` 一次关屏恢复地图图块及精灵，然后继续原有字体、对话框、bank 1 同步和配色恢复流程。其他路径仍使用原有恢复入口。该调整已由用户在 AP 上实测确认解决退出队伍菜单时的瞬间黑屏；同一修复已同步到 `CHS_Mod` 和 `CHS_MOD_RGB` 分支。

可用 `python tests/color_party_return_smoke.py ROM.gbc SAVE.sav OUTPUT_DIR` 检查退出队伍菜单时是否只有一次 LCD 关闭区间。输入存档需要已有宝可梦和图鉴；测试只读取存档并在内存副本上运行。

## 彩色版 VC 逐字等待优化

`CHS_MOD_RGB_COL` 的 `make red_vc green_vc blue_vc`（以及 `_prepare.command`）在生成每份 VC `.patch` 后，自动运行 `src/tools/vc_text_wait.py`。它按同次构建的普通 ROM、SYM、MAP 定位文字等待循环，在 ROM0 空闲区加入小函数，仅在帧计数非零时调用 `DelayFrame`；三个版本分别计算地址。普通和 Debug ROM 字节不因该功能改变，GBC 双速保持开启。

生成器校验指令、空闲区及现有 Mode 1 补丁重叠，并以原子替换方式更新 `.patch`；校验失败会让构建失败。重复运行不会追加重复区块。这里只优化逐字显示，不改菜单或音效等待。分发时必须将普通彩色 ROM 与同次构建的 `.patch` 配套使用。

VC 模拟器色板修复 `code.ips` 和 `SoundMultiSample = 2` 的 `config.ini` 由旁边的 pokerelease 发布流程添加，不写入游戏 ROM。

## 设置菜单版本号

在 `src/constants/version.asm` 修改 `CHS_VERSION`。版本号保留在设置菜单原有的 `Vertext` 位置，彩色版另有独立的 `c011` 标识（`src/engine/menus/main_menu.asm` 的 `ColorVertext`），不从 `src/xlsx/data.xlsx` 读取。普通版、Debug 版与 VC 版共用这个设置。
