---
layout: app
slug: carrom-board
privacy_slug: carrompool
title: "Carrom Board: Classic Pool"
short_tagline: "Crisp physics and classic tabletop carrom designed for quick, distraction-free sessions."
package_id: "com.aliwan.carrompool"

status: "released"
status_label: "Featured Release"
status_color: "emerald"
category: "games"
genre: "Board Game · Offline"
featured: true
order: 1

version: "1.4.0"
apk_size: "14 MB"
min_android: "Android 7.0+"
release_date: "2026-08-15"
last_updated: "2026-12-13"
privacy_effective_date: "2026-12-14"
offline_support: true
orientation: "Portrait"

play_url: "https://play.google.com/store/apps/details?id=com.aliwan.carrompool"
github_url: ""

icon: ""
icon_fallback: "CB"
cover_screenshot: ""
screenshots:
  - src: ""
    caption: "Top-Down 2.5D Board"
  - src: ""
    caption: "Classic, Freestyle, Timer & Cushion"
  - src: ""
    caption: "Offline 1v1 Nearby Mode"

highlights:
  - "Smooth, deterministic 60 FPS striker physics"
  - "Classic, Freestyle, Timer & Cushion modes + offline 1v1 Nearby"
  - "Compact 14 MB download with procedural thematic boards"

monetization: "Free · Optional Rewarded Ads"
data_collection: "We do not collect, store, or transmit personal data. Game progress, workshop unlocks, and match history remain strictly on your device."
third_party_sdks:
  - name: "Google AdMob"
    url: "https://support.google.com/admob/answer/6128543"
  - name: "Google Play Services (Nearby Connections)"
    url: "https://policies.google.com/privacy"
permissions:
  - name: "Bluetooth / Nearby Devices (Optional)"
    reason: "Requested only when you choose to host or join a local offline 1v1 match via Nearby Connections."
  - name: "Network Access (Optional)"
    reason: "Used only when loading optional rewarded ads or Google Play updates."

changelog:
  - version: "1.4.0"
    date: "2026-12-13"
    changes:
      - "Upgraded all 9 boards and coins to a Top-Down 2.5D tabletop finish."
      - "Added server-free 1v1 offline multiplayer via Google Nearby Connections."
      - "Switched ad loading to just-in-time preloading with an ad-free onboarding grace period."
  - version: "1.3.0"
    date: "2026-11-29"
    changes:
      - "Added Freestyle point mode and 4-phase human-like AI rival state machine."
      - "Introduced procedural thematic board, striker, and pocket-trail sets."
---

## Overview

**Carrom Board: Classic Pool** brings traditional tabletop carrom to Android without bloated menus, mandatory logins, or constant internet checks. Built with Flutter and the Flame engine, every board inlay and striker trail is procedurally rendered to keep the install size compact while delivering crisp 60 FPS physics.

## Four Ways to Play

- **Classic Mode**: Pocket your color pucks and cover the Queen.
- **Freestyle Mode**: Fast point-scoring matches (White 20, Black 10, Queen 50) racing to 160 points.
- **Timer Mode**: 20-second shot clock for snappy decision-making.
- **Cushion Mode**: Bank off a rail before striking for technical trick-shot practice.
