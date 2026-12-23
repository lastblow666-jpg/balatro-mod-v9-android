# Balatro Mod v9 — Android Port (`v9-fix5`)

This repository contains **only the Android port** of the Balatro v1.0.1o Mod v9 expansion (`com.balatromod.game`, `versionCode 95`, `versionName 1.0.1o-mod-v9-fix5`), structured cleanly for editing in **Google AI Studio** or locally with Apktool / LÖVE 11.5.

> **Security note:** No signing keystore (`.jks`), passwords, PC executables (`.exe`), or compiled `.apk` binaries are committed to this repository. Supply your own Android keystore when rebuilding locally.

## Project Structure

```text
android/
  AndroidManifest.xml          # Sensor landscape, package com.balatromod.game
  apktool.yml                  # Apktool config (doNotCompress: arsc, png, ogg, ttf, jkr)
  classes.dex                  # LÖVE 11.5 Android embed DEX
  lib/                         # arm64-v8a & armeabi-v7a native libs (liblove.so, etc.)
  res/                         # Android resources & custom launcher icons
  unknown/                     # Meta/runtime files from embed APK
  original/                    # Original manifest metadata
  assets/                      # Full unpacked game & mod Lua/shader/texture/sound/font assets
    dexopt/                    # Preserved ART dexopt profile
    main.lua                   # Android mobile hooks (haptics, keep-awake, focus autosave, CRT off)
    game.lua                   # Sound/shader fallback lists, prototype/pool/HUD wiring
    globals.lua                # F_MOBILE_UI = true on Android
    expansion_content.lua      # v1–v9 expansion: Jokers, Fool cards, Relics, Gold economy, infinity sprite
    card.lua / cardarea.lua    # Relic tray rendering, orbiting 3D motes, shader uniforms
    functions/
      UI_definitions.lua       # Dedicated Mods settings tab, Gold HUD, Relic tray UI, infinity HUD
      button_callbacks.lua     # Relic redeem/reroll/use_card logic
      common_events.lua        # ease_dollars, ease_gold, round eval Gold row & Cash Out display
      state_events.lua         # Jimbo shop_1 tutorial (Gold, Relics, Fool, Jokers)
    resources/
      shaders/                 # OpenGL ES-safe GLSL shaders (glitch, enh_anim, soul_relic, dark_front, etc.)
      textures/1x & 2x/        # Official-style pixel atlases (Fool, Jokers, Vouchers/Relics, Gold, etc.)
      fonts/                   # Game fonts (including m6x11plus.ttf)
      sounds/                  # 80 OGG audio assets
    localization/              # All 15 languages patched (Mods tab, Relics, Gold, Fool, Jokers)
scripts/
  build_android.ps1            # Reproducible apktool -> zipalign -> apksigner Windows build script
```

## Key Features Included (`v9-fix5`)
- **4 Fool cards** above Ace (`H_F, C_F, D_F, S_F`) + **`j_error`** (Rarity 5, glitch shader).
- **40+ Expansion Jokers**, **10+ Vouchers**, **30+ Animated Enhancements**, **20 Decks**, **20 Planets**, **6 Booster Packs**, **20 Seals**, **20 Tags**, **20 Blinds**.
- **Gold Economy** + **17 Relics** with 3D orbiting pixel motes & **3-slot sellable Relic tray** (`G.exp_relics`).
- **Android / OpenGL ES polish:** `MY_HIGHP_OR_MEDIUMP` (`highp`) shaders, unpacked `assets/` with directory-listing fallbacks (80 `.ogg`, 23 `.fs`), `F_MOBILE_UI`, haptics, keep-screen-awake, two-finger deselect, CRT off by default.
- **`Mods` Settings Tab:** Clean dedicated tab for **Full Game Mode** (Ante 12 + scaled difficulty) and **Infinite Money & Gold**.
- **Pixel `∞` HUD symbol:** Rendered via nearest-neighbor sprite (`exp_get_inf_sprite`) so `$∞` and `[coin] ∞` never overlap or show missing-glyph boxes (`m6x11plus.ttf` lacks `U+221E`).
- **Relic Redeem Crash Fix (`v9-fix5`):** Fixed `functions/button_callbacks.lua:2331` (`area and area.cards and area.cards[1]`) after `exp_remove_shop_relic_box()` clears `G.shop_relic`, plus safe UI/particle cleanup.

## Rebuilding the APK Locally (Windows PowerShell)

```powershell
$env:BALATRO_KS_PATH = "C:\path\to\your.jks"
$env:BALATRO_KS_ALIAS = "your_alias"
$env:BALATRO_KS_PASS = "your_password"
.\scripts\build_android.ps1 -ApktoolJar "C:\path\to\apktool.jar" -OutApk ".\Balatro-Mod-v9-Android.apk"
```

> **Tip for Google AI Studio:** When editing Lua or shader files inside `android/assets/`, remember to keep OpenGL ES precision guards (`MY_HIGHP_OR_MEDIUMP`) and update `android/apktool.yml` (`versionCode` / `versionName`) before rebuilding.
