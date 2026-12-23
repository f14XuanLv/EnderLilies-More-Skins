[**English**](README.md) | **简体中文**

# 《终焉之莉莉》“更多皮肤” 模组

本模组为《终焉之莉莉：骑士寂夜》提供了强大的皮肤切换系统。它不仅包含多套预设皮肤，还支持创作者通过配套的 SDK 快速开发并导入自定义 Spine 皮肤。

---

## 🎮 游戏内效果预览

<img src="docs/images/gif/switch_skin_while_atacking.gif" height="400">

<img src="docs/images/gif/Lily_Nekomimi.gif" height="300"> <img src="docs/images/gif/Lily_Christmas.gif" height="300" alt="圣诞莉莉游戏内预览">

---

## ⬇️ 下载与安装

下载官方 [UE4SS_v4.0.0.zip](https://github.com/UE4SS-RE/RE-UE4SS/releases/download/v4.0.0/UE4SS_v4.0.0.zip)，再从本模组的 [Releases](https://github.com/f14XuanLv/EnderLilies-More-Skins/releases/tag/v1.1.0) 下载同一版本的 `Mods_v1.1.0.zip` 和 `LogicMods_v1.1.0.zip`。

> [!NOTE]
> 旧版用户请先退出游戏，把 `Win64` 下旧版的 `UE4SS.dll`、`UE4SS-settings.ini`、`dwmapi.dll` 和 `Mods/` 移到游戏目录外备份。若装有其他模组，请保留备份，按各自的安装说明迁移。

在 Steam 中右键点击《终焉之莉莉》，选择「管理 → 浏览本地文件」，打开 `ENDER LILIES/EnderLilies/`。以下路径都从这里开始。

1. **安装 UE4SS**。将 `UE4SS_v4.0.0.zip` 解压到 `Binaries/Win64/`，确保 `dwmapi.dll` 和 `ue4ss/` 与游戏的运行程序同级。
2. **安装 Lua 脚本**。把 `Mods_v1.1.0.zip` 直接解压到 `Binaries/Win64/ue4ss/`，将其中的 `Mods/` 与现有目录合并。三个模组各带一个 `enabled.txt`，无需覆盖 `mods.txt`。若之前改过配置，请确认 `BPModLoaderMod` 和 `BPML_GenericFunctions` 均为 `1`。脚本源码见 [Mods/](Mods/)。
3. **安装皮肤资源**。将 `LogicMods_v1.1.0.zip` 中的 `LogicMods/` 放到 `Content/Paks/` 下。更新时替换全部 9 个同名文件，保留其他模组的文件。

安装后可按下方目录树检查文件。每组资源都包含 `.pak`、`.ucas` 和 `.utoc` 三个文件。

```text
ENDER LILIES/EnderLilies/
├── Binaries/Win64/
│   ├── EnderLiliesSteam-Win64-Shipping.exe
│   ├── dwmapi.dll
│   └── ue4ss/
│       ├── UE4SS.dll
│       ├── UE4SS-settings.ini
│       └── Mods/
│           ├── mods.txt
│           ├── SwitchSkinMod/
│           ├── ParticleSystemManager/
│           └── AbilitiesMod/
└── Content/Paks/LogicMods/
    ├── EnderLilies_More_Skins_Mod.{pak,ucas,utoc}
    ├── EnderLilies_More_Skins_Mod_Chunk3_0_P.{pak,ucas,utoc}
    └── EnderLilies_More_Skins_Mod_Chunk4_0_P.{pak,ucas,utoc}
```

进入可操作莉莉的场景后，按 **`Alt + 8`** 切换到圣诞装。

---

## 🎭 皮肤预览与操作 (Skin Preview & Controls)

进入游戏后，按 **`Alt + 数字/字母键`** 切换皮肤。重复按同一快捷键可循环切换该组的变体。

> [!IMPORTANT]
> 换肤、切换变体或进入幽灵模式时，会自动卸下已装备的「曾经失去的东西」和「污秽的幻影」。两件遗物仍留在背包中，其他遗物不受影响。

### 1. 原版阶段皮肤 (Blighted Stages)
这些皮肤基于莉莉在游戏剧情中的秽鬼化进程。

| 编号 | 快捷键 | 基础预览 (Base) | 附加变体 (Variants) |
| :--- | :--- | :---: | :--- |
| **p0001** | `Alt + 1` | <img src="docs/images/p0001_Lily/p0001_Lily-locomotion-idle_0.png" height="200"> | <img src="docs/images/p0001_Lily/p0001_1_Lily-locomotion-idle_0.png" height="200"> <img src="docs/images/p0001_Lily/p0001_2_Lily-locomotion-idle_0.png" height="200"> |
| **p0002** | `Alt + 2` | <img src="docs/images/p0002_Lily/p0002_Lily-locomotion-idle_0.png" height="200"> | `-` |
| **p0003** | `Alt + 3` | <img src="docs/images/p0003_Lily/p0003_Lily-locomotion-idle_0.png" height="200"> | `-` |
| **p0004** | `Alt + 4` | <img src="docs/images/p0004_Lily/p0004_Lily-locomotion-idle_0.png" height="200"> | `-` |
| **p0005** | `Alt + 5` | <img src="docs/images/p0005_Lily/p0005_Lily-locomotion-idle_0.png" height="200"> | `-` |
| **p0006** | `Alt + 6` | <img src="docs/images/p0006_Lily/p0006_Lily-locomotion-idle_0.png" height="200"> | `-` |

### 2. 独立自定义皮肤 (Advanced Skins)
通过 SDK 制作的具有独立骨骼和动画能力的扩展皮肤。

| 编号 | 快捷键 | 基础预览 (Base) | 附加变体 (Variants) |
| :--- | :--- | :---: | :--- |
| **p0007** | `Alt + 7` | <img src="docs/images/p0007_Lily/p0007_Lily-locomotion-idle_0.png" height="200"> | <img src="docs/images/p0007_Lily/p0007_1_Lily-locomotion-idle_0.png" height="200"> <img src="docs/images/p0007_Lily/p0007_2_Lily-locomotion-idle_0.png" height="200"> |
| **p0008** | `Alt + 8` | <img src="docs/images/p0008_Lily/p0008_Lily-locomotion-idle_0.png" alt="圣诞莉莉" height="200"> | `-` |

### 3. 特殊模式 (Special Mode)

| 功能 | 快捷键 | 基础预览 | 效果描述 |
| :--- | :--- | :--- | :--- |
| **幽灵模式** | `Alt + 0` | <img src="docs/images/p0001_Lily/p0001_ghost_Lily-locomotion-idle_0.png" height="200"> | 莉莉将进入纯白状态，<br>按下 Alt + 其他已注册数字键 可恢复。 |

---

## 角色技能修改（额外内容）

### 黑色骑士（快捷键 Alt + X）

#### 平A

**艾尔登法环 · 黄金律法风格 · 神圣属性附魔**

<img src="docs/images/gif/S5000_Basic_Apply1_ABCDE_Ground.gif" height="450">

<img src="docs/images/s5000_Unknown/S5000_Basic_Apply1_B_Ground.png" height="250"> <img src="docs/images/s5000_Unknown/S5000_Basic_Apply1_C_Ground.png" height="250">

---

### 骑士长尤利乌斯（快捷键 Alt + Z 轮换）

#### 奥义

**东方Project · 魔理沙 · 恋符「Master Spark」**

<img src="docs/images/s5030_Leader/S5030_Sp_Apply1.png" height="350">

---

**艾尔登法环 · 黑夜魔法风格 · 黑夜彗星亚兹勒**

<img src="docs/images/s5030_Leader/S5030_Sp_Apply2.png" height="350">

---

**镭射炮 · 苍蓝色调**

<img src="docs/images/s5030_Leader/S5030_Sp_Apply3.png" height="350">

---

## 🛠️ 模组开发 (SDK & Development)

如果您是创作者，希望制作并发布属于自己的莉莉皮肤，请参阅以下全套开发套件与指引：

### 开发文档
*   [**快速上手指南 (环境搭建与构建)**](docs/GETTING_STARTED.zh-CN.md) — 包含从零搭建 UE 4.26.2 开发环境、获取项目代码，到运行自动化脚本构建模组的全流程验证指南。
*   [**皮肤制作与接入规范**](docs/SKIN_CREATION.zh-CN.md) — 讲解模组支持的两类皮肤（简单皮肤 / 高级皮肤）的概念、文件命名规范、目录结构要求，以及如何将其注入游戏引擎。
*   [**源码修改与对齐说明**](docs/DEVELOPMENT_NOTES.zh-CN.md) — **【进阶】** 深入了解本 SDK 如何通过修改 Spine Runtime 源码，实现与原版游戏资产结构及逻辑的“像素级”对齐。

### 在线工具
> [!TIP]
> **[Ender Lilies More Skins Modding Toolkit](https://f14xuanlv.github.io/EnderLilies-More-Skins-Modding-Toolkit/)**
> 这是一个纯前端的在线工具，支持像素级还原打包纹理、一键生成高级皮肤骨骼模板及自动对齐 ID 引用。

---

## 🔮 核心潜力与技术上限 (Core Potential & Technical Ceiling)

本项目的意义不仅在于“换装”，它建立了一套完整的 Spine 资产重构工作流。通过深入理解本项目的 SDK 与对齐逻辑，你可以触达以下技术上限：

### 1. 项目工作流的上限：深度重构与完全转换
本模组的构建工作流支持对莉莉进行**像素级以外的结构性修改**：
*   **外挂部件与装饰**：你可以为莉莉添加原本不存在的骨骼与挂件（例如：会动的猫耳、随风飘动的披风或全覆盖的长裙）。
*   **动作特效增强**：你可以通过修改 Spine 骨骼逻辑，为特定动作注入全新的视觉特效。例如，将《空洞骑士》主角小骑士的二段跳 **“帝王之翼”** 特效完全移植给莉莉，或为闪避动作添加残影骨骼。
*   **角色完全替代 (Total Conversion)**：只要保持动画状态（Animation State）的命名规范与逻辑结构不变，你可以将莉莉**彻底替换为另一个角色**（如替换为《血源诅咒》的玛丽亚或完全原创的角色），并保留原版所有流畅的战斗反馈。

### 2. 底层原理的上限：全游戏主题重塑
本项目所采用的资产对齐与注入原理，理论上适用于游戏内**任何基于 Spine 驱动的对象**：
*   **全对象覆盖**：通过参考本项目的逻辑，你可以对游戏内的**普通敌人、Boss、NPC** 甚至具有物理动画的环境物件进行同样的修改与拓展。
*   **特定主题化改造**：由于可以统一修改所有 Spine 对象的骨骼与贴图，开发者有能力发起“全游戏主题重绘计划”。例如，将所有 Boss 联动为特定的动漫角色，或将全游戏美术风格统一重塑为“赛博朋克”或“极简简笔画”风格。
*   **结论**：这套方案实际上提供了一个 **“游戏美术补丁包”** 的底层框架，其最终上限是将《终焉之莉莉》变成一个承载完全不同艺术表达的平台。

---

## 🤝 贡献与投稿

非常欢迎社区成员分享创作的皮肤！

1.  **提交作品**：如果您创作了优质的皮肤，可以通过以下任意方式进行投稿：
    *   **GitHub**: 提交 **Pull Request** 或开启一个新的 **Issue**。
    *   **Discord**: 直接私信联系作者，分享您的作品。
2.  **加入计划**：优秀的皮肤资产将会被整合进本模组的后续 Release 版本中，并注明作者信息。

#### 联系作者
如果您在开发过程中遇到技术难题，或有任何合作意向，可以通过以下方式联系我：

<a href="https://discord.com/users/1132873678389006386">
  <img src="https://img.shields.io/badge/Discord-f14xuanlv-7289DA?style=for-the-badge&logo=discord&logoColor=white" alt="Discord">
</a>

---

## 💖 鸣谢

*   [EnderLilies.DebugMod](https://github.com/Trexounay/EnderLilies.DebugMod)
*   [EnderLilies.DebugModExtended](https://github.com/EnderLiliesFans5040/EnderLilies.DebugModExtended)
*   [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS)
*   [p0001_1_Lily 皮肤来源](https://github.com/DreamerArumia/Ender-Lilies-Reskin-Mod)