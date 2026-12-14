---
layout: post
title: "Fixing an 11% AdMob Show Rate with Just-In-Time Preloading"
date: 2026-12-13
app_slug: carrom-board
post_type: "engineering"
post_type_label: "Engineering"
build_tag: "AdMob & Retention"
summary: "How unconditional ad preloading on app launch caused an 11.21% AdMob Show Rate, and how switching to a 3-match grace period with just-in-time preloading solved it."
why_it_matters: "Eliminates wasted ad requests during onboarding and non-ad matches, protecting AdMob Show Rate and eCPM while keeping the first 3 matches completely ad-free."
tags:
  - "Flutter"
  - "AdMob"
  - "Monetization"
  - "Optimization"
cover_image: ""
---

## The Bottleneck

While inspecting live AdMob metrics for **Carrom Board: Classic Pool**, a sharp mismatch stood out: **238 requests** and **214 matched requests** produced only **24 impressions** — an **11.21% Show Rate**.

Tracing the lifecycle revealed two compounding causes:

1. Interstitial and Rewarded ads were preloaded unconditionally on every cold app launch.
2. At the same time, the first Interstitial was gated behind a 10-match onboarding grace period. Because the 2-match interval counter started at `0`, the first ad did not actually trigger until **Match 12**.

As a result, short casual sessions continuously fetched ads that were never eligible to be displayed.

## What Was Fixed

- **Calibrated Onboarding Pacing:** Lowered `kInterstitialGraceMatches` to `3`, keeping the first three matches completely ad-free while firing the first Interstitial cleanly on Match 4 (then 6, 8, and so on).
- **Just-In-Time Preloading:** Refactored `AdService` to call `willNextSoloMatchShowInterstitial` when a solo match starts, preloading only when the upcoming match is actually scheduled to display an ad.
- **Conditional Rewarded Ads & Expiry Guard:** Restricted Rewarded ad preloading inside `NearbyLobbyScreen` to trigger only when daily free slots are empty, and added a 50-minute cache expiry guard so stale ads are never held indefinitely.

## Takeaway

Player-first pacing and healthy ad metrics work best together when ad fetching is aligned with actual display eligibility rather than app startup.
