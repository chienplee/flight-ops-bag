<div align="center">

# ✈️ Flight Ops Bag

**Interactive digital reference toolkit for airline flight operations**

[![GitHub Pages](https://img.shields.io/badge/Live%20Demo-GitHub%20Pages-2ea44f?style=for-the-badge&logo=github)](https://chienplee.github.io/flight-ops-bag/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](LICENSE)
[![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)]()
[![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)]()

<br>

<img src="https://img.shields.io/badge/Zero%20Dependencies-000?style=flat-square" alt="Zero Dependencies" />
<img src="https://img.shields.io/badge/Offline%20Ready-000?style=flat-square" alt="Offline Ready" />
<img src="https://img.shields.io/badge/iPad%20Optimized-000?style=flat-square" alt="iPad Optimized" />

<br><br>

A collection of beautifully crafted, self-contained HTML tools designed for pilots to use on iPad during flight operations. No frameworks. No build steps. No internet required. Just open and fly.

[**Live Demo →**](https://chienplee.github.io/flight-ops-bag/)

</div>

---

## 📋 Tools

| Tool | Description | Type |
|------|-------------|------|
| **FT / Meter Converter** | Altitude conversion table (RVSM highlighted) with Southbound/Northbound columns | Reference Table |
| **Handover Briefing** | 12-item relief crew handover checklist with real-time progress tracking | Interactive Checklist |
| **TEM Card** | Threat and Error Management card — flag relevant items for pre-flight briefing | Interactive Grid |
| **Holding Speed** | ICAO 8168 / FAA TERPS / Special holding speed limits with country search filter | Reference + Search |
| **Runway Change / Diversion** | 8-item sequential checklist for runway changes and diversion procedures | Interactive Checklist |

## ✨ Features

- **🎨 Adaptive Theme** — Auto-switches between light and dark mode based on local time (day/night). Manual toggle available.
- **📱 Fully Responsive** — Fluid typography with `clamp()`, CSS Grid reflow, and `safe-area-inset` support for iPad multitasking (Slide Over, Split View, Full Screen).
- **⚡ Zero Dependencies** — Pure HTML + CSS + vanilla JS. Each file is completely self-contained. No npm, no build, no framework.
- **✈️ Offline Ready** — Works without internet after first load (only external dependency is Google Fonts, gracefully falls back to system fonts).
- **🔍 Country Search** — Holding Speed tool includes a real-time search filter to quickly find which speed limits apply to a specific country or FIR.
- **📊 Progress Tracking** — Checklists show animated progress bars with completion banners.
- **🖱️ Tap Interactions** — Tap rows to highlight, tap items to check off, tap country tags to filter.

## 🏗️ Architecture

```
flight-ops-bag/
├── index.html                    # Main navigation — card-based launcher
├── ft_meter_adaptive.html        # FT ↔ Meter conversion table
├── handover_adaptive.html        # Relief crew handover briefing checklist
├── tem_card_adaptive.html        # Threat & Error Management card
├── holding_speed_adaptive.html   # Holding speed reference + country search
└── runway_change_adaptive.html   # Runway change / diversion checklist
```

### Design System

All files share a consistent design system:

```css
/* Core color tokens (dark theme) */
--bg:       #0b1120    /* Deep navy background */
--card-bg:  #111827    /* Card surface */
--accent:   #4ade80    /* Primary green accent */
--accent2:  #22d3ee    /* Secondary cyan accent */

/* Light theme automatically overrides all tokens */
body.light { --bg: #f0f4f8; --card-bg: #ffffff; ... }
```

- **Typography**: [Inter](https://fonts.google.com/specimen/Inter) — clean, legible, designed for UIs
- **Sizing**: Fluid with `clamp()` — no breakpoint jumps
- **Layout**: CSS Grid + Flexbox — no media query spaghetti
- **Theme**: Auto day/night with `new Date().getHours()`

## 🚀 Getting Started

### Option 1: Open directly
Each HTML file is self-contained. Just open any `.html` file in a browser or on iPad.

### Option 2: GitHub Pages (recommended)
Visit the live deployment: **[chienplee.github.io/flight-ops-bag](https://chienplee.github.io/flight-ops-bag/)**

### Option 3: Local server
```bash
# Clone the repo
git clone https://github.com/chienplee/flight-ops-bag.git
cd flight-ops-bag

# Serve locally (pick one)
python3 -m http.server 8080
# or
npx serve .
```

## 🛫 Usage on iPad

1. Open the GitHub Pages URL in Safari
2. Tap **Share → Add to Home Screen** for app-like experience
3. Works offline after initial load
4. Supports all iPad multitasking modes:
   - **Full Screen** — maximum detail
   - **Split View** — reference alongside other apps
   - **Slide Over** — quick glance without leaving current app

## 🤝 Contributing

Contributions are welcome! If you'd like to add a new reference tool:

1. Fork the repo
2. Create your HTML file following the existing design system (copy color tokens from any existing file)
3. Add a nav card in `index.html`
4. Submit a PR

**Design guidelines:**
- Self-contained single HTML file (no external JS/CSS besides Google Fonts)
- Must include both light and dark theme support
- Must be responsive down to 320px width
- Include `viewport-fit=cover` and safe area padding for iPad
- Add a fun comment in the file header (it's tradition)

## 📄 License

MIT — use it, modify it, share it. If it helps even one pilot find the right holding speed faster, it was worth it.

---

<div align="center">

**Built with ☕ and ✈️ by Peter Lee**

*No aircraft were harmed in the making of this toolkit.*
*Several cups of coffee, however, were consumed entirely.*

</div>
