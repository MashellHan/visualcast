<div align="center">

# 🎙️ VisualCast

English | [简体中文](./README.md)

**Turn daily information streams into interactive visual podcasts with synced animated boards, live captions, and full-episode follow-along transcripts**

*Audio-Synced Interactive Courseware Podcast Studio — Zero MP4 Rendering, Pure Static Web + RSS*

[![Live Demo](https://img.shields.io/badge/Live%20Demo-mxhan.com%2Fvisualcast-f97316?style=for-the-badge&logo=cloudflare&logoColor=white)](https://mxhan.com/visualcast/)
[![RSS Feed](https://img.shields.io/badge/RSS-2.0%20Podcast-0284c7?style=for-the-badge&logo=rss&logoColor=white)](https://mxhan.com/visualcast/feed.xml)
[![Python 3.11+](https://img.shields.io/badge/Python-3.11%2B-3776ab?style=for-the-badge&logo=python&logoColor=white)](pyproject.toml)
[![Zero Video Render](https://img.shields.io/badge/Render-SVG%2FHTML%20Real--Time-10b981?style=for-the-badge)](#what-is-visualcast)

<br />

<img src="docs/images/hero-studio-dark.png" alt="VisualCast Studio Dark Mode — 3-Show Daily Interactive Podcast" width="100%" />

</div>

---

## ✨ What Is VisualCast?

Traditional podcasts are audio-only, while traditional explainer videos are slow and expensive to render on an automated daily schedule.

**VisualCast** takes a lighter, clearer approach: driven by **broadcast-normalized spoken audio and millisecond sentence timestamps**, the browser renders multi-scene interactive courseware in real time (architecture flows, before/after comparisons, key metric cards, original benchmark charts, and KOL quote cards), paired with **synced single-line captions**, **a multi-show daily playlist**, and **a scrollable auto-following full transcript**.

| Key Metric | Measured Result (2026-12-10 Initial Launch) |
| :--- | :--- |
| 🎧 **Multi-Show Daily Page** | **3 independent shows** (Daily X `05:47` · GitHub Trending `05:13` · KOL Radar `02:15`), `13:15` / `12 chapters` total |
| 🎬 **Multi-Scene Synced Animation** | **9 declarative scene templates**, auto-switched by audio `cues`, **zero MP4 rendering time** |
| 🔊 **Broadcast Audio Loudness** | `edge-tts` + `ffmpeg` EBU R128 loudness normalization (`-16 LUFS`), `0.75x ~ 2.0x` playback speed |
| ⚡ **Zero-Backend Static Deploy** | Complete static bundle (HTML + MP3 + RSS) is only **26 MB**, hosted on Cloudflare Workers Assets |

---

## 🖼️ Interface Preview

<table>
  <tr>
    <td width="50%">
      <img src="docs/images/studio-light-github.png" alt="GitHub Trending · Blueprint Light Theme" />
      <p align="center"><b>GitHub Trending (Blueprint Style · Light Mode)</b><br />Distinct visual accent per show + card-based show switcher on the right</p>
    </td>
    <td width="50%">
      <img src="docs/images/show-kol-spotlight.png" alt="KOL Radar · Quote Spotlight Dark Theme" />
      <p align="center"><b>KOL Radar (Spotlight Quote Card · Dark Mode)</b><br />Published elastically based on high-signal daily takes, never padded for runtime</p>
    </td>
  </tr>
  <tr>
    <td colspan="2">
      <img src="docs/images/transcript-autofollow.png" alt="Scrollable full-episode auto-following transcript" />
      <p align="center"><b>Full-Episode Transcript + Smooth Auto-Follow</b> — Switching chapters keeps prior text intact; click any sentence to jump across chapters; manual scrolling pauses auto-scroll</p>
    </td>
  </tr>
</table>

---

## 🎯 Core Capabilities

- **Three visual themes on one listening page**: `Daily X` (warm orange editorial), `GitHub Trending` (cyan-blue engineering blueprint), and `KOL Radar` (magenta-violet spotlight), sharing a unified ~80vh studio stage with one-click Dark / Light toggle.
- **Audio-driven multi-scene stage**: Supports `hero`, `topics`, `flow` (Archify-style interactive architecture diagrams), `compare`, `metrics`, `matrix`, `checklist`, `media` (original charts/screenshots), `kol_quote`, and `callout` — switching scenes sentence-by-sentence with no video pre-rendering.
- **Scrollable full-episode follow-along & notes**: Expands three-column notes ("What it is / Problem solved / Key takeaway") and the full multi-chapter transcript below the player, smoothly highlighting the active sentence.
- **Clean separation between editorial and engineering**: Editorial work maintains structured topic briefs, spoken scripts, and storyboard JSON; engineering maintains the reusable renderer, audio normalization pipeline, and duration gates (`30s–180s` per item, `≤20m` total).
- **Configurable domains & data sources**: Keyword weights, watchlists, voices, and duration limits live in `config/profiles/*.json`; pluggable adapters switch to AI, open source, finance, or custom RSS feeds without modifying code.

---

## 🏗️ Architecture & Pipeline

```mermaid
flowchart LR
    A["Multi-Source Ingest\nDaily X · GitHub · KOL · RSS"] --> B["Scoring & Selection\nProfile Selector"]
    B --> C["Script & Storyboard\nScript + Storyboard JSON"]
    C --> D["TTS & Timeline\nEdge TTS + Cues"]
    D --> E["Broadcast Audio Mastering\nffmpeg -16 LUFS + Transitions"]
    E --> F["Static Visual Podcast Build\nInteractive HTML + MP3 + RSS"]
    F --> G["One-Command Publish\nCloudflare / Static Host"]
```

### Directory Layout

```text
visualcast/
├── config/profiles/     # Show profiles (daily-x / github-trending / kol-radar / custom templates)
├── podcast_studio/
│   ├── sources/         # Pluggable source adapters (Daily X / GitHub / RSS / JSON)
│   ├── selector.py      # Interest scoring, deduplication, and editorial filtering
│   ├── storyboard.py    # Declarative multi-scene validation and cue parsing
│   ├── tts/             # Speech synthesis + technical pronunciation lexicon + sentence cues
│   ├── audio/           # ffmpeg EBU R128 loudness normalization and seamless concatenation
│   ├── site/            # Interactive visual podcast player template + RSS 2.0 generator
│   └── pipeline.py      # End-to-end build pipeline and duration gates
├── content/episodes/    # Daily topic briefs, scripts, storyboards, and original media
└── tests/               # Unit tests
```

---

## 🚀 Quick Start

```bash
git clone https://github.com/MashellHan/visualcast.git
cd visualcast
python3 -m venv .venv && .venv/bin/pip install -e .

# 1. Run unit tests
.venv/bin/python -m unittest discover -s tests -v

# 2. Re-render the interactive podcast site from an existing bundle manifest
.venv/bin/python -m podcast_studio.cli render-site \
  --manifest content/episodes/2026-12-10/bundle.json \
  --site-out output/site

# 3. Ingest candidates and build an episode from scratch
.venv/bin/python -m podcast_studio.cli ingest \
  --profile config/profiles/daily-x.json \
  --date 2026-12-10 \
  --out content/episodes/2026-12-10

.venv/bin/python -m podcast_studio.cli build \
  --profile config/profiles/daily-x.json \
  --script content/episodes/2026-12-10/script.json \
  --brief content/episodes/2026-12-10/brief.json \
  --site-out output/site \
  --work-dir output/work
```

> Live demo: [**https://mxhan.com/visualcast/**](https://mxhan.com/visualcast/)
