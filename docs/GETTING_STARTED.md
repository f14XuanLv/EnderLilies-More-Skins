# SDK Environment Requirements and Configuration

This document will guide you through setting up the complete development environment for ENDER LILIES "More Skins" mod.

## I. Environment Requirements

### 1. Basic Development Environment (Required)
*   **Operating System**: Windows 10 or higher
*   **Unreal Engine**: UE 4.26.2

### 2. Core Toolchain (As Needed)
*   **Deep Development (if your work involves C++ source code modifications)**: 
    *   Visual Studio 2019 or 2022
    *   Workload: Desktop Development with C++
    *   Windows SDK: 10.0.18362 or higher
*   **Skin Creation (Art)**:
    *   Spine Pro: 3.8.99 (tested compatible with 3.8.75)
    *   Image Processing: Adobe Photoshop or similar software
*   **Version Control**: 
    *   Git

## II. Project Acquisition and Basic Configuration

### 1. Clone the Project
It's recommended to clone the project repository locally using Git:
```bash
git clone https://github.com/f14XuanLv/EnderLilies-More-Skins.git
```

### 2. Configure Engine Path
To enable automation scripts, you must associate your Unreal Engine installation path:
1.  Open [`Scripts/config.bat`](/Scripts/config.bat).
2.  Modify `UE4PATH` to your actual installation directory:
    ```bat
    set "UE4PATH=C:\Game\UE\UE_4.26"
    ```

## III. Quick Start: Build and Initialize

After configuring the engine path, follow the steps below to build the assets with UE 4.26.2. For in-game testing, follow the [installation guide](../README.md) to install the official [UE4SS v4.0.0](https://github.com/UE4SS-RE/RE-UE4SS/releases/download/v4.0.0/UE4SS_v4.0.0.zip) and the [Lua mods](../Mods/).

### 1. Verify Project Launch
*   **Action**: Double-click [`EnderLilies.uproject`](/EnderLilies.uproject) in the project root directory.
*   **Goal**: Ensure successful entry into Unreal Editor without error popups. If errors occur here, please check if UE 4.26.2 is correctly installed.

### 2. Execute Automated Build
Run the following two scripts in sequence to generate necessary mod files using sample assets in the project:

1.  **Generate Mod Assets**: Execute [`Scripts/Run_CreateMoreLilySkins.bat`](/Scripts/Run_CreateMoreLilySkins.bat)
    *   *Function: Scans the [`ExtendSkins`](/ExtendSkins/) directory, automatically completes asset conversion, skin classification, data table injection, and chunking configuration.*
2.  **Package Resources (Cook & Package)**: Execute [`Scripts/package.bat`](/Scripts/package.bat)
    *   *Function: Compiles and extracts assets, generating game-readable patch packages (LogicMods).*

## IV. Advanced Development: C++ Compilation

If you have modified the **C++ source code** in the `Source/` or `Plugins/` directories (e.g., similar to those described in [Source Code Modifications and Alignment](/docs/DEVELOPMENT_NOTES.md)), you must recompile the project for the changes to take effect.

*   **Prerequisites**: Ensure Visual Studio and C++ components are installed as per the [Core Toolchain](#2-core-toolchain-as-needed) section.
*   **Action**: Close Unreal Editor and execute [`Scripts/Build_GameEditorTarget.bat`](/Scripts/Build_GameEditorTarget.bat).
*   **Function**: This script invokes the Unreal Build Tool (UBT) to recompile C++ source code into editor binaries (.dll) for the Win64 platform.
*   **Goal**: Once the compilation is complete, restart [`EnderLilies.uproject`](/EnderLilies.uproject) to load the updated code logic.

## V. Completeness Checklist

After completing the above steps, if your project directory contains the following artifacts, the SDK development environment has been successfully set up.

### 1. Mod Artifacts (LogicMods)
*   [ ] `LogicMods/` folder has been generated.
*   [ ] Folder contains corresponding `.pak`, `.ucas`, and `.utoc` files.

### 2. Loader Environment (UE4SS)
*   [ ] The game's `EnderLilies/Binaries/Win64/` folder contains `dwmapi.dll` and `ue4ss/UE4SS.dll`.
*   [ ] Copy `SwitchSkinMod`, `ParticleSystemManager` and `AbilitiesMod` from [`Mods/`](../Mods/) to `Win64/ue4ss/Mods/`. Keep the `enabled.txt` in each folder.
*   [ ] Copy the newly built `LogicMods/` folder into `EnderLilies/Content/Paks/`. Press `Alt + 8` in gameplay to switch to Christmas Lily.

> `BPModLoaderMod` looks for a `ModActor` in every `.pak`. You can ignore `ModClass ... is not valid` messages for `Chunk3_0_P` and `Chunk4_0_P` only. These packages contain the data table and skill assets. Check that the main package logs `Actor: ModActor_C`.

### 3. Data Validation (DataTable)
*   [ ] `Content/_Zenith/Gameplay/Data/DT_SpineData_p0000.uasset` has been automatically updated based on `ExtendSkins` content.