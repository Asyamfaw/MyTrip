---
name: "MyTrip Design System"
description: "Clean, friendly, card-based Indonesian mobile tourism design system inspired by Traveloka and Agoda for Flutter/Android."
---

## Overview

MyTrip ("Explore More, Travel Better.") is a modern Indonesian tourism discovery and trip-planning Android application built for Flutter. The visual language blends Traveloka's structured navigation, search clarity, and category hierarchy with Agoda's rich destination photography, clean booking cards, and trustworthy checkout flow.

The interface is light-first, airy, and approachable: crisp white cards (`#FFFFFF`) float over a cool sky-tinted canvas (`#F5F8FC`), anchored by vibrant ocean blue (`#1677E8`) and tropical cyan (`#00B8D9`) accents. Typography uses **Poppins** for friendly, geometric legibility across headings, body copy, and pricing.

## Colors

The palette centers on MyTrip's ocean blue primary and tropical cyan secondary, paired with a cool off-white background and deep navy ink for high-contrast readability on Android displays.

- **Primary (`#1677E8`):** Brand identity, active navigation states, links, and primary interactive highlights.
- **Primary Action (`#0F62C9`):** Deepened primary tone ensuring WCAG AA 4.5:1 contrast with white button labels.
- **Secondary (`#00B8D9`):** Tropical cyan accent for badges, promotional highlights, and secondary tags.
- **Background (`#F5F8FC`):** Soft cool canvas behind cards and sections.
- **Surface (`#FFFFFF`):** Elevated cards, bottom navigation bar, and input fields.
- **Semantic Status:** Green (`#16A34A`) for confirmed bookings, amber (`#F59E0B`) for ratings and upcoming alerts, and red (`#DC2626`) for cancellations and wishlist removal.

```yaml
colors:
  brand-blue: "#1677E8"
  primary: "#0F62C9"
  on-primary: "#FFFFFF"
  primary-container: "#E8F2FD"
  on-primary-container: "#002F65"
  secondary: "#00B8D9"
  on-secondary: "#001F27"
  secondary-container: "#D9F5FF"
  on-secondary-container: "#003641"
  background: "#F5F8FC"
  on-background: "#172B4D"
  surface: "#FFFFFF"
  on-surface: "#172B4D"
  surface-container: "#EFF4FA"
  surface-container-low: "#F8FAFD"
  on-surface-variant: "#4E5D73"
  muted-text: "#5A687C"
  outline: "#D5DFEC"
  outline-variant: "#E6ECF5"
  success: "#16A34A"
  on-success: "#272727"
  success-container: "#DCFCE7"
  on-success-container: "#14532D"
  warning: "#F59E0B"
  on-warning: "#172B4D"
  warning-container: "#FEF3C7"
  on-warning-container: "#78350F"
  error: "#DC2626"
  on-error: "#FFFFFF"
  error-container: "#FEE2E2"
  on-error-container: "#7F1D1D"
```

## Typography

**Poppins** is used across headlines, titles, body copy, and labels for a cohesive, friendly mobile travel experience that maps directly to Flutter's `GoogleFonts.poppins()`. **Spline Sans Mono** is reserved for booking IDs and reference codes.

```yaml
typography:
  display-lg:
    fontFamily: "Poppins"
    fontSize: 36px
    fontWeight: 700
    lineHeight: 44px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Poppins"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.25px
  headline-lg:
    fontFamily: "Poppins"
    fontSize: 24px
    fontWeight: 700
    lineHeight: 32px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Poppins"
    fontSize: 20px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: -0.15px
  title-lg:
    fontFamily: "Poppins"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  title-md:
    fontFamily: "Poppins"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
  title-sm:
    fontFamily: "Poppins"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Poppins"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Poppins"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  body-sm:
    fontFamily: "Poppins"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 18px
    letterSpacing: 0.1px
  label-lg:
    fontFamily: "Poppins"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0.1px
  label-md:
    fontFamily: "Poppins"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0.2px
  label-sm:
    fontFamily: "Poppins"
    fontSize: 11px
    fontWeight: 500
    lineHeight: 14px
    letterSpacing: 0.2px
  mono-md:
    fontFamily: "Spline Sans Mono"
    fontSize: 13px
    fontWeight: 600
    lineHeight: 18px
    letterSpacing: 0.5px
```

## Layout & Spacing

Designed for a standard Android mobile viewport (`390px` width) using a fluid single-column grid with `16px` horizontal page margins and a strict `4px`/`8px` spacing scale. Cards and sections are separated by generous vertical gaps (`16px`–`24px`) so destination photography breathes without visual clutter.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  section: 28px
  page-margin: 16px
```

## Elevation & Depth

Cards sit on `#FFFFFF` surfaces above the `#F5F8FC` background using subtle, cool-tinted ambient shadows (`0 4px 16px rgba(23, 43, 77, 0.06)`) and crisp `1px` `outline-variant` borders where needed for separation. Bottom navigation bars and sticky booking footers use an upward shadow (`0 -4px 16px rgba(23, 43, 77, 0.06)`) to anchor the viewport cleanly.

## Shapes

Friendly, modern Android corners ranging from `12px` to `20px` across cards, inputs, and buttons, with pill-shaped chips (`9999px`) for category filters and status badges.

```yaml
rounded:
  sm: 8px
  DEFAULT: 12px
  md: 12px
  lg: 16px
  xl: 20px
  full: 9999px
```

## Motion & Micro-interaction

Interactions feel crisp and responsive like native Flutter Material widgets: fast state transitions (`150ms`) on taps, chips, and bottom navigation switches, and smooth decelerating transitions (`250ms`) for route pushes and sheets.

```yaml
motion:
  state-change:
    duration: 150ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 250ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Tone:** Warm, helpful, and inspiring in a natural Indonesian-English bilingual travel tone (e.g., *"Mau liburan ke mana?"*, *"Explore More, Travel Better."*, *"Booking Berhasil!"*).
- **Capitalisation:** Title Case for screen headers, destination names, and primary CTAs; Sentence case for descriptions and helper text.
- **Formatting:** Prices in Indonesian Rupiah formatted as `Rp 150.000` with `tabular-nums`; ratings formatted to one decimal place (e.g., `4.8`).
- **Action Labels:** Clear, outcome-oriented labels (`Confirm Booking`, `Lihat My Trip`, `Kembali ke Home`, `Book Now`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Chip** → `@components/chip.html` — `chip-action`, `chip-input`, `chip-with-icon`
- **Searchbar** → `@components/searchbar.html` — `searchbar-standard`, `searchbar-with-suggestions`
