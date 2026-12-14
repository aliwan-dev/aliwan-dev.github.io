---
layout: post
title: "Building Server-Free 1v1 Offline Multiplayer with Google Nearby Connections"
date: 2026-12-03
app_slug: carrom-board
post_type: "engineering"
post_type_label: "Engineering"
build_tag: "Offline Multiplayer"
summary: "How we wired a native Kotlin Nearby Connections plugin and host-authoritative turn reconciliation so two Android phones can play 1v1 Carrom with zero internet or servers."
why_it_matters: "Friends sitting together can launch an offline 1v1 Carrom match in seconds with zero internet connection, no manual IP entry, and zero backend server costs."
tags:
  - "Android"
  - "Kotlin"
  - "NearbyConnections"
  - "Multiplayer"
cover_image: ""
---

## The Goal: Local 1v1 Without Servers or Room Codes

Carrom is naturally a social tabletop game, yet many casual players want to play together offline without burning mobile data or dealing with backend matchmaking servers.

## What Was Built

- **Native Kotlin Bridge:** Implemented `NearbyConnectionsPlugin` backed by `play-services-nearby:19.3.0` so Flutter can advertise, discover, and connect nearby devices over Bluetooth and Wi-Fi Direct seamlessly.
- **1-Tap Lobby Guidance:** Built `NearbyLobbyScreen` to guide players cleanly through Bluetooth, Location (required on Android 8.1–11), and Nearby permissions with no IP addresses or manual room codes.
- **Host-Authoritative Sync:** Added `RemoteNearbyTurnDriver` and `NearbyTurnSettledPayload` reconciliation so two phones (tested cross-version across Android 8.1 and Android 11) stay 100% synchronized while each player shoots comfortably from their own bottom baseline.

## Keeping Social Play Uninterrupted

Local 1v1 matches are separated from solo ad pacing: players can unlock a same-day 10-match Nearby block via an optional rewarded ad in the lobby, ensuring zero interstitial interruptions while two friends are actively playing together.
