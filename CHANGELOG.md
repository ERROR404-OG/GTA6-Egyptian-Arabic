# Changelog

## v1.1.0 (2026-12-20) — Hotfix by ERROR404
- **Fixed missing initial/medial Meem (`مـ` / `ـمـ`) in `Cairo Comfort`:** `removeOverlaps` had emptied `U+FEE3` and `U+FEE4` at `wght=450`. Added automatic per-glyph bbox-preserving fallback to raw instantiated outline and audited **all 17 fonts × 2,640 Arabic glyph slots (`EMPTY = 0`)** in both `Cairo Comfort` and `Tajawal Comfort`.
- **Official GTA VI English-passthrough database (`1,500+` verified UI-only hashes, `0` dialogue touched):**
  - Built directly from `NotHGM/gta6-hash-database` + `OnlyMoisties/gta6-native-db` with strict protection blocking all `522,650` `PED`/`STORY`/`PHONE_SMS`/`SOCIAL` hashes.
  - Vehicles, motorcycles, boats & aircraft (`889`), custom presets (`198`), weapons (`193`, incl. `Chang Woo Model 9`, `Kozlov KZ-59`, `Duke 556`), garage procedural nicknames `VEH_NAME_*` / `VEH_LAST_NAME_*` (`106`, fixing `Crusher هدم`, `بطل صاروخ`, `هليكوبتر الطريق السريع`, `محمول شارع`), weapon attachments `WEAPONMOD_*` / `COMPONENT_*` / `WCT_*` (`63`), vehicle manufacturers (`52`), and weapon manufacturers (`21`, incl. `Zhang Wu`).
  - Generic vehicle categories remain Arabic (`عربية SUV`, `دراجة ATV`, `عجلة BMX`, `شمال`).
- **Fixed weapon wheel stat mistranslation:** `Accuracy` was mistranslated as `إريكا` → fixed to **`الدقة`** across all 6 hashes (`PM_ACCURACY`, `PROG_WEAPONS_ACCURACY`, `PROG_WEAPONS_PLAYER_ACCURACY`, `PROG_STAT_SHOOTRANGE_STAT_A`, and twins).
- **Simplified installation guide & `Install_Egyptian_Arabic.bat`:** Clear 3-step quick-install right at the top of `README.md`.

## v1.0.0 (2026-12-20) — By ERROR404
- Initial full Egyptian Arabic release (`568,620` packed entries; `249,713` subtitles-only entries).
- Custom 4-style `Cairo Comfort` + 3-weight `Tajawal Comfort` LAF1 font packs.
- Stripped combining harakat/tashkeel across `26,336` entries (`harakat_remaining = 0`).
- RTL BiDi protection for `@mentions`, `#hashtags`, and URLs/domains.
- Smart anti-orphan DP wrapping across `277,609` entries (`Subtitles`, `PHONE_SMS`, `SOCIAL`).
- Fixed multi-color & `~COLOR_...~` / `~HUD_COLOUR_...~` tag inversions (`0` leaks/errors).
- Gender consistency pass (`140` contextual fixes).
