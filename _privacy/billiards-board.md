---
layout: privacy-app
app_id: com.aliwan.billiards
app_slug: billiards-board
title: "Privacy Policy — Billiards Board"
last_updated: "07 December 2026"
description: "Privacy Policy for Billiards Board (8-Ball & 9-Ball offline & 2P Nearby billiards game)."
---

Your privacy is our priority. This document explains what data **Billiards Board** (`com.aliwan.billiards`) handles, how device permissions are used, and the rights you have.

## Data We Collect

### Data You Provide Directly

- **Player Profile Name** (optional, stored locally on your device only, defaulting to `"Player"`). Used solely to display your name on the in-game scoreboard and to nearby friends when hosting or joining a local 2P Nearby match.

### Data Collected Automatically

- **We do not collect any personal, analytics, telemetry, or usage data automatically.**
- Billiards Board does not include third-party advertising SDKs, behavioral tracking, or remote backend servers.

## Device Permissions & How They Are Used

To support **2P Nearby** offline local multiplayer between two phones in the same room, Android requires the following local connectivity permissions depending on your Android version:

- **Bluetooth (`BLUETOOTH_SCAN`, `BLUETOOTH_CONNECT`, `BLUETOOTH_ADVERTISE`)**
- **Wi-Fi & Nearby Devices (`ACCESS_WIFI_STATE`, `CHANGE_WIFI_STATE`, `NEARBY_WIFI_DEVICES`)**
- **Location (`ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`)** — required by Android OS (especially Android 12 and below) to discover nearby Wi-Fi Direct / Bluetooth peers.

**Important:** These permissions are used **strictly for peer-to-peer local discovery and shot synchronization** between two nearby devices. Billiards Board never reads, tracks, stores, or transmits your GPS location or device identifiers to any server or third party.

## How We Use Data

Your local profile name, match statistics, unlocked cosmetic items, and game settings are used solely to:

- Provide core single-player, training, and local 2P Nearby gameplay functionality
- Save your local progress, match snapshots, and preferences on your device

**We do not sell, rent, or share your data with any third parties.**

## Data Storage & Security

- All profile names, career stats, coins, unlocked cue/felt themes, and saved match snapshots are stored **100% locally** on your device using Android `SharedPreferences`.
- Uninstalling the app or clearing app data in Android Settings permanently removes all stored local data.

## Your Rights

You have the right to:

- Edit or clear your local Player Profile Name at any time inside the app's Profile or Settings menu
- Delete all locally stored data at any time by clearing app storage or uninstalling the app
- Deny Nearby permissions if you only wish to play offline single-player, Ladder, or Training modes

For any privacy questions or requests, contact us at the email address below.

## Policy Changes

If there are significant changes to this policy (for example, when introducing online features or analytics in a future update), we will update this page and notify users via in-app release notes at least 7 days before the changes take effect.

## Contact Us

Questions or requests regarding privacy:

**Email**: aliwan.dev@gmail.com  
**Subject**: [Billiards Board] Privacy
