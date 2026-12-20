# Changelog

## v1.0.0 (2026-12-20) — By ERROR404
- **Full Egyptian Arabic localization** (`568,620` packed UI + Phone + Social + Story + Ped entries; `249,713` subtitles-only entries).
- **Custom 4-style `Cairo Comfort` LAF1 font pack** (`450 / 650 / 780 / True Italic 620`) with `skia-pathops` overlap removal (`uniFE8E`, `uniFEFC` flattened to 1 contour; Bold Alef stem refined from `143` → `113`) while preserving 100% of Rockstar's native Latin/number glyphs.
- **Included `Tajawal Comfort` LAF1 font pack** as an optional alternative.
- **Stripped combining harakat/tashkeel** across `26,336` entries (`harakat_remaining = 0`) to eliminate Scaleform glyph collision blobs.
- **RTL BiDi protection** for `@mentions`, `#hashtags`, and URLs/domains (e.g. `@tittymeat`, `#shortkings`, `rockstargames.com/privacy`).
- **Smart anti-orphan balanced wrapping** (`277,609` entries rewrapped) tuned for Subtitles (`max_w=52`), `PHONE_SMS` (`max_w=29`), and `SOCIAL` (`max_w=32`).
- **Native English passthrough for 180 verified vehicle models, manufacturers & weapon labels** (`Carbonizzare`, `Enduro 72`, `FCR 1000`, `XLS`, `Benefactor`, `Schyster`, ...) while keeping generic categories Arabic (`عربية SUV`, `دراجة ATV`, `عجلة BMX`, `شمال`).
- **Fixed multi-color and `~COLOR_...~` / `~HUD_COLOUR_...~` tag inversions** (`0` QTAG leaks, `0` UTF-8 errors, `0` odd tildes, `0` bare tags, `0` unshaped words).
- **Gender consistency pass:** audited `653` flagged lines and applied `140` contextual masculine/feminine fixes.
- **Added 1-click installer** (`Install_Egyptian_Arabic.bat`) supporting VODKA, LARP, LARPCity, and any GTA VI port with native `mods\` support.
