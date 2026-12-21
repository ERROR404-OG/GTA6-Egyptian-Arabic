# سجل التغييرات

## [v2.4.0 Preview 26](https://github.com/ERROR404-OG/GTA6-Egyptian-Arabic/releases/tag/v2.4.0-preview.26) — By ERROR404

- اتصحّحت ترجمة التحدي في خناقة الأتوبيس وردود تانية في الشارع. لما المقصود إن الشخصية تنط فعلًا، الترجمة بتوضح الحركة المطلوبة.
- اتفصل كلام المتكلم عن نفسه عن صيغة مخاطبة جيسون ولوسيا. بعض ردود المارة بقى ليها أربع صيغ حسب مين بيتكلم ومين بيسمع.
- اتراجعت أسئلة الخروج بين الشخصيتين، وأوامر الشرطة والتهديدات والشتايم حسب الموقف. في الأسئلة المشتركة اتستخدمت صياغات تنفع للشخصيتين لما السياق يسمح.
- في التعريب الكامل، اتفصلت تسميات زي «السائح» و«السائحة» حسب مفتاح الشخصية، واتراجعت أوصاف حالة الشخصيات.
- اتضافت اختبارات للحوارات في حزمة التعريب الكامل وحزمة الحوار بس.

### تغييرات من المعاينات السابقة موجودة في المعاينة ٢٦

- اتراجعت ردود السواقين والمارة، وحوار الجيم والمطاردات، والفرق بين مخاطبة شخص واحد ومجموعة.
- اتوحّدت أسماء حفر الميني جولف واتراجعت أوصاف ملحقات العربيات. التعريب الكامل فيه ١٥ كارت للقصة والتوقيت و٣٧ نص شاشة إضافي.
- رجعت ١٠ جمل للحوار مع التحقق من النص الأصلي لما نفس المفتاح بيظهر في أكتر من سياق.
- المثبّت بيطلب ملف `Preview_Audit.json` وبيراجع بصمات ملفات المود قبل استبدال النسخ القديمة. التحديث بيحتفظ بإعداداتك الموجودة.

[دليل التثبيت والرجوع للإصدار السابق](INSTALL.md)

## v2.3.0 — Golden Edition by ERROR404

- Reviewed NPC and playable-character dialogue from a live session and expanded coverage of shortened questions and dependent verbs with bilingual regression tests.
- Fixed UI, phone, social, and vehicle text. Kept product names together through right-to-left layout and added a whole-pack runtime token comparison against the bilingual source.
- Preserved singular address in a Spanish social reply and corrected two phrases in a book excerpt.
- Require an exact source-text match before translating the cruise-control readout. Preserve unrelated native text sharing the same key.
- Published the protagonist and heartbeat together. Preserved the last confirmed slot during short VISE gaps and added game-build and asset preflight checks before activating localization.
- Replaced the Windows installer with a folder picker, explicit support for common port layouts, rollback, and post-install file verification. Existing configuration stays intact.

## v2.2.0 — Golden Edition by ERROR404 (local test build)

- Reworked misplaced profanity with bilingual context and kept natural Egyptian emphatic and vulgar expressions.
- Reviewed NPC requests, police commands, group address, and first-person agreement observed during play. The dialogue engine now links a narrow set of consecutive commands and preserves acknowledgment interjections.
- Added confirmed speaker names and explicit gendered titles. Ambiguous speaker labels leave first-person gender to the text, with neutral phrasing where the bilingual dialogue supports it.
- Restored verified NPC dialogue in subtitles-only mode. Shortened the store tip and preserved the three original product names.

## v2.1.0 — Golden Edition by ERROR404 (local test build)

- Rebuilt both packs from the bilingual source, the Egyptian translation archive and original dialogue tables.
- Split scripted, group, named-recipient and ambient dialogue. Limited live variants to approved lines or ambient lines with address evidence. Reject newly generated agreement conflicts.
- Identified and resolved 31 source hash collisions using exact native text. Unknown native texts pass through unchanged.
- Separated the active player from speaker agreement. Added subtitle and synchronization diagnostics.
- Rewrote observed introduction and shop lines and added independent corpus and runtime regressions. In-game verification is pending.

## v2.0.3 — Golden Edition by ERROR404 (local test build)

- Reviewed the prison, diner, police encounters, social captions, phone and weapon menus. Preserved native names for 230 more UI keys. All 249,713 subtitle keys remain.
- Restored dialogue turns, caption resets, timing and control sequences. Protected whole words from partial substitutions.
- Added exact speaker labels, conservative first-person agreement and support for matching copied dialogue. Reject ambiguous text matches. Log matching modes and stop treating stalled JSON sync as current.
- Tested with the packaged LAR2 data. In-game confirmation is pending.

## v2.0.0 (2026-12-20) — Golden Edition by ERROR404
- **Live Dual-Gender Runtime Engine (`LAR2` v2 + `src/gender.rs` + `scripts/arabic_gender_sync.luau`):**
  - Re-architected `gta6_arabic_fr.dll` (built in Rust with 0 errors/warnings and zero MinGW runtime dependencies; `9/9` unit & real-pack integration tests passed).
  - Introduced **`LAR2` v2** dual-gender binary pack format (20-byte index entries with deduplicated shared strings; backwards-compatible with `LAR1` v1):
    - `ar_strings_packed.bin`: `567,248` entries (`135,238` distinct dual-gender M/F pairs, `432,010` deduplicated shared, `69,972,850` bytes).
    - `ar_subtitles_only.bin`: `249,713` entries (`54,340` distinct dual-gender M/F pairs, `195,373` deduplicated shared, `30,044,463` bytes).
  - Added `scripts\arabic_gender_sync.luau` (validated with `validate-luau-scripts.py`: `0 error(s), 0 warning(s)`) polling `PLAYER::_GET_PLAYER_CHARACTER_HASH` every `0.25s` and writing `scripts\.data\arabic_gender_sync.json` via `vise.storage.set` (with automatic fallback to `discord_rpc.json` `"protagonist"` field and zero-VISE subtitle speaker detection for `Lucia`/`Jason`/`Shayna`/`Connie`/`Devin`).
  - Added `gender_engine = auto | male | female` setting in `gta6_arabic_fr.ini`.
  - Built & unit-tested `gender_engine_ar.py` (`20/20` test suites passed) with clause-safe 1st/3rd-person guards, proclitic `و` imperatives, negative verbs, object-pronoun suffixes, participle+`ني` forms, and unwrapping of artificial `~n~` breaks inside vocatives (e.g. `يا~n~صاحبي`).
  - Fixed all Women's Prison lines including `0x14AD0C9D` (`Melendez`, always female for Lucia) and `0x09AF025E` (`drive careful bro` / `pick you up`).
- **Rewritten Multi-Chunk `~sl:` Subtitle Formatter (`format_arabic_subtitle` in `src/text_hooks.rs`):**
  - Splits timed `~sl:...~` chunks so every non-empty chunk receives its colored speaker tag (`~HC_0x...~:{spk}~s~`) at the end of line 1 instead of only once across `16,158` multi-chunk entries.
  - Skips empty/tag-only chunks, prevents duplicate `::` colons and double spaces, and enforces strict buffer bounds.
  - Tightened subtitle wrap width from `52.0` to `44.0` so speaker prefixes never overflow.
- **Full Audit Passed:** `qtag=0 | ufffd=0 | odd_tilde=0 | unshaped=0 | harakat=0 | qasr_elkus=0`; retained all `1,552` official English vehicle/weapon/attachment/manufacturer passthroughs, `الدقة` fixes, and overlap-free `Cairo Comfort` font (`926,819`B, `15` chunks, `EMPTY=0`).

## v1.1.0 (2026-12-20) — Hotfix by ERROR404
- Fixed missing initial/medial Meem (`مـ` / `ـمـ`) in `Cairo Comfort` (`removeOverlaps` fallback, `EMPTY = 0` across all 17 fonts × 2,640 Arabic glyphs).
- Official GTA VI English-passthrough database (`1,522` verified UI-only hashes, `0` dialogue touched).
- Fixed `Accuracy` mistranslated as `إريكا` → `الدقة` across all 6 hashes.
- Simplified 3-step installation guide & `Install_Egyptian_Arabic.bat`.

## v1.0.0 (2026-12-20) — By ERROR404
- Initial full Egyptian Arabic release (`568,620` packed entries; `249,713` subtitles-only entries).
- Custom 4-style `Cairo Comfort` + 3-weight `Tajawal Comfort` LAF1 font packs.
- Stripped combining harakat/tashkeel (`harakat_remaining = 0`).
- RTL BiDi protection for `@mentions`, `#hashtags`, and URLs/domains.
- Smart anti-orphan DP wrapping across `Subtitles`, `PHONE_SMS`, `SOCIAL`.
- Fixed multi-color & `~COLOR_...~` / `~HUD_COLOUR_...~` tag inversions (`0` leaks/errors).
- Gender consistency pass (`140` contextual fixes).
