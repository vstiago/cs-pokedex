# CaracaSoft PokéDex

> **Pokédex com informações sobre todos os Pokémons da Geração Advance** — originally built in Delphi (2002–2009) and hosted on [SourceForge](https://sourceforge.net/projects/cspokedex/).

[![Open Web Edition](web/assets/og-card.png)](https://vstiago.github.io/cs-pokedex/)

## Play / Browse in Browser (PWA)

**[Open CaracaSoft PokéDex Web Edition](https://vstiago.github.io/cs-pokedex/)**

The browser edition in [`web/`](web/) faithfully recreates the original 2009 Windows / Delphi desktop interface and runs directly off data exported from the original `.tvs` binary database files:
- **386 Generation Advance Pokémon** in Portuguese (plus `#0 - MISSINGNO`), with a deterministic **Pokémon of the Day** on load
- **Normal & Shiny Gen 3 sprites** (64×64 transparent) side-by-side
- **355 moves** with both **Ruby/Sapphire/Emerald** and **FireRed/LeafGreen** learnsets, including **Move Tutor** labels (`Tutor F/L` & `Tutor E`)
- **77 abilities**, **184 evolutions**, **breeding data** (egg groups, male/female ratios, hatch steps), and search by Name / Type / Move / Ability (`F3`)
- **Installable Offline PWA:** Install from Chrome/Edge/Safari on desktop or mobile, and use **Arquivo → Baixar sprites offline** to cache all 772 sprites for 100% offline use.

## 2009 Delphi Desktop vs. 2026 Web Edition

| Original 2009 Delphi App (SourceForge) | 2026 Retro Web Edition (GitHub Pages) |
| :---: | :---: |
| ![2009 Delphi Blastoise](docs/screenshots/2009-delphi-blastoise.jpg)<br>*Primeira Aba — Blastoise (2009)* | ![2026 Web Blastoise](docs/screenshots/2026-web-blastoise.png)<br>*Primeira Aba — Blastoise (Web)* |
| ![2009 Delphi Eevee](docs/screenshots/2009-delphi-eevee.jpg)<br>*Segunda Aba — Status & Evolução (2009)* | ![2026 Web Combusken Shiny](docs/screenshots/2026-web-combusken-shiny.png)<br>*Criação + Sprites Normais & Shiny (Web)* |

<details>
<summary>Original 2009 Tela de Golpes screenshot</summary>

![2009 Delphi Tela de Golpes](docs/screenshots/2009-delphi-golpes.jpg)

</details>

## Original Windows Installer (2009)

The original 2009 Windows installer (`InstallCSPokedex.exe`, MD5 `8dca652bd0c7e4eb66e1b4aa56e42126`) is preserved in the [`2009.07.04` GitHub Release](https://github.com/vstiago/cs-pokedex/releases/tag/2009.07.04) — and still runs on modern Windows!

## Historical Archive

- Tag [`sourceforge-archive`](https://github.com/vstiago/cs-pokedex/tree/sourceforge-archive) preserves the exact 4-commit SourceForge SVN snapshot (`r1`–`r4`, 2009–2010).
- `trunk/`, `branches/`, and `docs/` remain untouched from the original SVN repository (aside from adding `docs/screenshots/` for this README).
