# 皮肤制作与接入规范

本文档将指导您了解本模组的皮肤分类规范、文件结构要求，并将制作好的美术资产通过自动化脚本导入到虚幻引擎中。

## 📝 前置准备

在开始制作皮肤之前，请确保您已完成以下准备：
1.  ✅ **环境就绪**：已按照 **[快速上手指南 (GETTING_STARTED.zh-CN.md)](GETTING_STARTED.zh-CN.md)** 成功搭建了全链路开发环境，并跑通了打包流程。
2.  ✅ **了解工具箱**：强烈建议配合 **[“更多皮肤” 模组 制作工具箱](https://f14xuanlv.github.io/EnderLilies-More-Skins-Modding-Toolkit/)** 并阅读其 **[说明文档](https://github.com/f14XuanLv/EnderLilies-More-Skins-Modding-Toolkit/blob/main/README.zh-CN.md)** 进行创作，这能为您节省 90% 的基础资源获取与配置时间。

---

## 🎯 核心概念：皮肤类型与限制

引擎自动化导入脚本（Python）会根据**文件夹名称**和**文件后缀**自动判定您的皮肤类型。本模组支持以下两种形态：

### 1. 简单皮肤 (Simple Skins)
*   **适用场景**：仅修改角色外观配色、花纹，不改变模型轮廓和动作。
*   **命名规范**：`p000x_y_Lily.png` (其中 $x \in [1, 6]$ 为原版阶段，$y \ge 1$ 为您的自定义序号)。
*   **技术限制**：
    *   **必须**为 `1024x256` 像素。
    *   基于原版贴图修改，无法修改骨骼动画 (`.skel`)。
    *   *注：您可以使用在线工具箱的“简单皮肤纹理打包器”一键生成符合要求的贴图。*

### 2. 高级皮肤 (Advanced Skins)
*   **适用场景**：添加新挂件（猫耳、尾巴）、彻底更改服装结构或重构角色动作特效。
*   **命名规范**：基础版为 `pzzzz_Lily.png` ($zzzz \ge 0007$)；衍生换色版（变体）为 `pzzzz_y_Lily.png` ($y \ge 1$)。
*   **技术限制与导出建议**：
    *   需提供完整的 Spine 三件套（`.png`, `.atlas`, `.skel`）。
    *   **纹理格式**：必须为 **RGBA8888**。
    *   **尺寸对齐**：基础版的图集尺寸无严格限制，但其**衍生版（变体）的图集尺寸必须与基础版保持完全一致**。

    *   **推荐的导出设置（关键）**：
        为了确保自动化脚本能够正确对齐贴图，且修复骨骼在切换皮肤时可能出现的位移/错位问题，请严格参照以下设置：

        **A. 二进制导出设置**：
        ![Spine 骨骼导出设置](/docs/images/spine_skel_export_setting.png)
        *   **取消勾选**：非必要的数据、动画清理、警告。
        *   *原理：通过保留完整的关键帧数据（增加数据冗余），确保角色在动画切换时能正确重置骨骼状态，解决偏移问题。*

        **B. 纹理打包器设置**：
        ![Spine 纹理打包设置](/docs/images/spine_texture_packing_setting.png)
        *   **取消勾选（区域）**：去除X轴空白区 (Strip whitespace X)、去除Y轴空白区 (Strip whitespace Y)、旋转 (Rotation)、别名 (Alias)、忽略空白图片 (Ignore blank images)。
        *   **取消勾选（输出）**：**预乘Alpha (Premultiply Alpha)**。
        *   *原理：取消"预乘Alpha"以对齐原版游戏的 Straight Alpha 渲染管线；禁用区域裁剪和旋转以确保衍生版贴图能与基础版图集排版完全一致。*
        
        > [!IMPORTANT]
        > 如果你制作了高级皮肤的衍生版本（换色版），请务必保证其导出设置与基础版完全一致。

    *   *注：您可以使用在线工具箱的"高级皮肤模板生成器"一键生成对齐好 ID 和设置的基础模板。*

---

## 📁 强制目录结构

为了让 `Run_CreateMoreLilySkins.bat` 脚本能正确识别并归类您的资产，所有皮肤文件**必须**严格按照以下结构放置在项目根目录的 `ExtendSkins/` 文件夹下：

```text
EnderLilies-More-Skins/
└── ExtendSkins/
      ├── p0001_Lily/          # (简单皮肤组) 对应原版 p0001
      │   ├── p0001_1_Lily.png # 你的第 1 个换色作品
      │   ├── p0001_2_Lily.png # 你的第 2 个换色作品
      │   └── ...
      │
      ├── p000[2-6]_Lily/      # 规则与 p0001 相同
      │   └── ...
      │
      └── p0007_Lily/            # (高级皮肤组) 独立的新 ID
         ├── p0007_Lily.png      # 基础纹理（必需，RGBA8888）
         ├── p0007_Lily.atlas    # Spine 图集文件（必需）
         ├── p0007_Lily.skel     # Spine 二进制骨骼（必需）
         ├── DefaultSkins.json   # 自定义皮肤层级（可选，详见进阶说明）
         ├── p0007_1_Lily.png    # 高级皮肤的衍生换色版（可选）
         └── ...
```

---

## 🚀 完整导入与打包流程

### 步骤 1：准备美术资产
请前往 **[模组制作在线工具箱](https://f14xuanlv.github.io/EnderLilies-More-Skins-Modding-Toolkit/)** 获取切片、打包图集或生成高级皮肤模板。
如果您制作的是高级皮肤并在 Spine 中进行了编辑，导出时请确保：
*   **版本**：`3.8.99` (实测 3.8.75 亦可)
*   **格式**：Binary (`.skel`)
*   **贴图**：启用打包，格式选择 RGBA8888。
*   **导出设置**：请务必检查 **[高级皮肤技术建议](#2-高级皮肤-advanced-skins)** 中的设置截图，确保 `.skel` 包含完整数据且贴图未预乘。

### 步骤 2：放入指定目录
将制作好的 `.png` 或三件套，按照上一节的 **[强制目录结构](#强制目录结构)** 规范，放入 `ExtendSkins/` 对应编号的文件夹中。

### 步骤 3：执行自动化导入
> [!WARNING]
> **在执行此步骤前，请务必彻底关闭虚幻引擎 (Unreal Editor)！** 否则引擎会锁定资产文件导致导入失败。

1. 进入项目根目录的 `Scripts` 文件夹。
2. 双击运行 [`Run_CreateMoreLilySkins.bat`](/Scripts/Run_CreateMoreLilySkins.bat)。
3. 脚本会自动进行合法性校验、资产注入、数据表 (`DataTable`) 更新及打包分块（Chunking）配置。若命令行最终输出 `[SUCCESS] Mod assets generated and chunked!` 即代表导入成功。

### 步骤 4：打包与测试
1. 双击运行 [`Scripts/package.bat`](/Scripts/package.bat) 进行资产打包。
2. 按[安装说明](../README.zh-CN.md)安装 UE4SS v4.0.0 和 Lua 模组，将构建生成的 `LogicMods/` 文件夹复制到 `EnderLilies/Content/Paks/`。
3. 启动游戏，使用 `Alt + 数字键` 实时检视您的创作成果。

---

## 🔧 进阶：自定义皮肤层级 (DefaultSkins.json)

以[圣诞莉莉](../ExtendSkins/p0008_Lily/)为例，图集首页引用 `p0008_Lily.png`，图集中的区域路径和骨架中的对应路径使用相同的编号。制作新皮肤时，请从 `p0009_Lily` 开始，并同步修改 Spine 内的皮肤名、附件路径和导出文件名。

如需默认激活额外的皮肤层，可以在资产目录下添加 `DefaultSkins.json`。以下示例在圣诞装的三层基础上增加一层。

```json
{
  "DefaultSkins": [
    "_common",
    "p0008_Lily",
    "_Meat_Head_0",
    "_Your_New_Custom_Skin" 
  ]
}
```
*   `_common` 和 `_Meat_Head_0` 是原版共用层，通常需要保留。
*   `_Your_New_Custom_Skin` 替换为您在 Spine 编辑器中实际创建的 Skin 名称。
*   导入脚本读取到此 JSON 后，会自动将这些层级覆写进 UE4 的数据资产中，所以修改此项后，需要你依次重新运行 [`Run_CreateMoreLilySkins.bat`](/Scripts/Run_CreateMoreLilySkins.bat) 和 [`package.bat`](/Scripts/package.bat)。