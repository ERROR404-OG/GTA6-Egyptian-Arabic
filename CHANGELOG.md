# Changelog

## v2.4.0 Preview 33

- Compared with Preview 31, 484 full-pack entries changed, including 432 entries in the subtitle subset. A final local audit corrected one shared line (0x380800D5) so its address to both protagonists stays plural, matching the source. The design name “Home Street Home” was updated in both packs. Reviewed 24 collectible descriptions for consistent names, award years and gender agreement.
- Reworded seven dialogue lines shared by both protagonists to avoid assumptions about the listener. Shortened a phone comment and clarified the settings for threat indicators and muting when switching windows.
- Added `/suspectnative` and `-ScanSuspectNative -Json` for read-only discovery of installed Suspect Native v3.2.0. Detection checks the launcher configuration, latest launch record, bootstrap digest and component paths. Direct launching and bulk installation remain disabled for the installed Native layout.
- Added read-only discovery, optional bulk installation, per-port reporting and separate recovery records. The installer checks for disabled mod loading and rejects older Yotikz builds without mod support.
- Added session launch support for compatible classic engines and the Coroq and Kelvaroq launcher interfaces. Experimental native renderers remain unverified.
- Verified installation, updates, removal and recovery on 17 simulated layouts, including 8 checks of nested selections. Tested the packaged character sync script with simulated VISE events. The earlier Preview 33 candidate loaded all 15 font chunks on 14 isolated targets with the same runtime DLL. In-game character switching still needs live verification. See [the test report](QA_v2.4.0_preview_33.md) and [the setup guide](INSTALL.md).

## v2.4.0 Preview 31

- Updated 638 full-pack entries and 632 subtitle-pack entries against Preview 30. Fixed mismatched verb endings in street dialogue, singular instructions, literal uses of “jump” and a call from Lucia to Jason.
- Added a GitHub Latest check on installer launch, SHA-256 verified downloads, cache reuse, an offline switch and protection against older packages replacing a newer recorded install.
- Added LarpMoreBetter configuration detection, opt-in handling of Clean Launch and support for its bin-hosted player sync script. VISE is optional for installation.
- See [installation](INSTALL.md) and [QA coverage and limits](QA_v2.4.0_preview_31.md).

## v2.4.0 Preview 30

- Adjusted 17 entries against Preview 29, including slang and literal phrasing.

## v2.4.0 Preview 29

- Revised 1,604 entries against Preview 28. Improved listener agreement and restoration across partial updates.

## v2.4.0 Preview 28

- Improved recognition of copied subtitle text and revised plural forms and first-person dialogue.

## v2.4.0 Preview 26

- Rewrote the bus fight challenge and related street dialogue. Preserved literal instructions where someone actually jumps.
- Added reviewed four-way responses for speakers addressing Jason or Lucia. Split previously identical role labels using matching game catalogs.
- Revised story dialogue, threats, slang, police commands and character status labels. Added tests against compiled subtitle and full packs.

## v2.4.0 Preview 25 (local test build)

- Split ambient lines that used the same form of address for both protagonists. Corrected the driver's challenge, the gym exchange, police commands and the joke about paying attention.
- Added a check for wrong forms of address in shared and paired NPC lines. Both compiled language packs now have regression tests for the driver, police and gym scenes.
- The local verification installer checks the running port's directory so another copy of VODKA in a sibling folder can stay open.

## v2.4.0 Preview 24 (local test build)

- Reviewed first-person and addressee forms in the two protagonist voice banks, including partner greetings, named commands, and omitted first-person subjects. Rechecked the same source keys across 13 catalogs.
- Corrected Egyptian phrasing in police, chase, and ambient lines using exact English and previous text pairs. Fixed the photo question, the scoreboard, and the meaning of a slap.
- Extended the runtime to 197 first-person predicate pairs, protected the addressee, and added tests for both compiled protagonist slots.

## v2.4.0 Preview 23 (local test build)

- Revised single and group address, known speaker agreement and Egyptian slang. Translated confirmed English fragments inside timed dialogue while retaining the cue markers.
- Updated mini-golf name aliases and vehicle attachment descriptions. Recovered 15 more on-screen strings, including aim-lock help with its paragraph break and bold phrase intact.
- Kept the installer’s file verification and rollback checks. The public manifest contains pack coverage, file digests and DLL imports. Detailed source evidence stays in the local audit.

## v2.4.0 Preview 22 (local test build)

- Revised 458 dialogue strings for Egyptian register, speaker agreement, listener agreement, and police radio meaning. Aligned the source against 13 game catalogs.
- Corrected 43 UI strings and added 22 verified on-screen texts to full mode. Retained all 15 chapter and timeline cards.
- Kept 10 recovered subtitle keys guarded by their exact source and retained the base wording for ambiguous authored cues.
- Made the release manifest mandatory and verified staged installer payloads against the original manifest digests.

## v2.3.1 — Golden Edition by ERROR404

- Local test build for the street dialogue, tourist, mariachi and homeless attorney encounters.
- Kept the speaker’s self-description independent of listener changes. Improved Egyptian commands, insults, questions and direct forms of address.
- Matched copied subtitle fragments only at exact timing boundaries with a unique source. Preserved the map label when the original is a street name.
- Expanded the subtitle pack to 483,009 entries after checking source text, table membership and collisions. Added regression coverage for the captured session and revised HUD labels.
- Updated the Windows package. Upgrades preserve the existing settings.

## v2.3.0 — Golden Edition by ERROR404

- Reviewed NPC and playable-character dialogue from a live session and expanded coverage of shortened questions and dependent verbs with bilingual regression tests.
- Fixed UI, phone, social, and vehicle text. Kept product names together through right-to-left layout and added a whole-pack runtime token comparison against the bilingual source.
- Matched all three cruise-control messages to their exact original text before applying the Arabic HUD label.
- Kept a photography reply singular and corrected agreement and register in a book excerpt.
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
