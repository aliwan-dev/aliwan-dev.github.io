---
layout: post
title: "Top-Down 2.5D Board & Coin Rendering Without Breaking 2D Physics Precision"
date: 2026-12-10
app_slug: carrom-board
post_type: "design"
post_type_label: "Visual & Physics"
build_tag: "Canvas Renderer"
summary: "Upgrading all 9 procedural boards and pucks with recessed pockets, metallic corner caps, and dual-layer shadows while preserving exact top-down 2D rebound angles."
why_it_matters: "Delivers a tactile, premium tabletop look across every board skin with zero perspective distortion and zero changes to deterministic 2D physics or aim precision."
tags:
  - "Flutter"
  - "Flame"
  - "Canvas"
  - "GameFeel"
cover_image: ""
---

## Why We Avoided Perspective Tilt

Tilting a carrom board with fake 3D perspective immediately looks dramatic, but it introduces two real gameplay costs: bank-shot reflection angles become harder for players to read visually, and touch input requires extra unprojection math that can subtly drift across aspect ratios.

Instead, we upgraded our shared `CarromBoardComponent`, `CarromDisc`, `BoardSkin`, and Workshop preview renderers using a strict **Top-Down 2.5D** approach.

## What Was Built

- **Layered Board Depth:** Added an outer board drop shadow, directional inner frame bevel, 4-sided ambient occlusion inner shadows, and recessed chamfered pocket wells.
- **Theme-Matched Hardware:** Painted metallic corner caps tailored to each skin — gold, rose gold, frosted silver for `Arctic Slate`, and burnished copper for `Obsidian Ember`.
- **Tactile Coins & Match Choreography:** Upgraded coins with dual-layer shadows and lathe-turned grooves, paired with a skippable `1.05s` match-start coin-drop intro and a two-layer cached `ui.Picture` board so markings cleanly lift away at match end over `0.85s`.

## Performance Result

Because static wood bases and skin inlays are pre-baked into cached `ui.Picture` layers, the visual upgrade holds a steady 60 FPS even on budget Android Go hardware without inflating the APK with heavy PNG textures.
