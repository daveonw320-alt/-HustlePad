# HustlePad development roadmap

1. **Drip Lab** — Outfit collections and coordinated looks. Available.
2. **Leonida Live** — In-universe news and separate iRealm Edition. Available.
3. **Leonida Unprinted** — Discovered publications and menus. Available.
4. **Connections** — Encountered characters and associates. Available.
5. **Premium Vault** — Ultimate Edition benefits. Available.
6. **Snapbook** — Screenshots and photographic memories. Available.
7. **Larry’s Marketplace** — Fictional economic commentary; no treasury access. Available.

Keep existing modules, user records and spoiler-free regional discovery. Work in sequence.

Version 8.0: Premium Vault ships with local records, claim status, optional verification, linked expeditions and Chronicle export. Starter leads are not fresh entitlement verification. Preserve the current visual design until the planned core modules are complete.

Version 9.0: Snapbook adds local compressed image previews, albums, favorites, caption export and full backup integration. Original photos remain separate. Version 10.0: Larry’s Marketplace adds fictional dispatches and charts, an editorial desk and explicit iRealm Edition / Chronicles transfers. All seven core expansions are implemented. Next phase: user-directed cosmetic refinement, mobile testing and optional future private synchronization. No player records belong in this public repository.

## Quality of life — Field comfort

- 11.0: compact room navigation, pinned HQ shortcuts, unified search of existing records (current region by default), and quick capture for discoveries, memories, payouts and leads.
- 12.0: manual character cash snapshots, startup and motion preferences, visible local-save status, backup recovery protection, restore confirmation and storage failure handling. Data remains device-local; no automatic game integration or cloud sync.
- Next candidate stages: in-device testing, intentional cosmetic personalization, larger photo storage and safe private synchronization; avoid completion pressure and spoilers.

## Second development roadmap — approved

- 13.0 Identity Studio: four themes, selectable accent colors, optional room identity banners, appearance reset; existing classic palette remains default.
- 14.0 Living Odyssey: derived timeline from existing records, region/type/date sorting and search, original record links, text export; undated legacy entries remain undated.
- 15.0 Midnight Honey: dedicated leisure lounge, optional idea templates, favorite spots, linked outfits, enjoyed records and direct Sonar/Chronicles/Odyssey integration.
- Phase IV: Garden Integration — design only. No cloud service, accounts, API secrets, sync or collaborator access to private records have been enabled.

### Proposed private integration architecture

Keep the public static frontend separate from personal data. Do not commit real player records, screenshots, exported backups, access tokens or user identifiers to the public repository. Preserve the local storage key and support offline use and manual exports.

1. Separate schema-versioned record data from binary media. Prototype a local IndexedDB media store and explicit migration/rollback using synthetic images, with a backup path and quota checks before moving existing photo data.
2. Define a reviewable, schema-validated contribution packet for selected departments. It should carry only explicitly selected records, support stable record IDs and deduplication, and show additions/conflicts before applying them. This can work locally without cloud credentials.
3. Evaluate a private authenticated storage service only after choosing a provider and access model. Require per-user authorization enforced on the server, private media access, bounded uploads, least privilege, export and deletion, and no credentials in frontend code. A public site is not a private database.
4. Pilot on synthetic data, test conflict resolution and offline edits, then obtain owner approval before moving any personal collection or enabling paid resources or collaborator permissions. Keep local backups and a rollback plan.

Current state: local-only personal records. Existing code has simulated test coverage but iPad layout, photo import, offline launch and live deployment require device testing. No external service has been provisioned.

- 16.0: Midnight Honey now has separate Bonnie & Clyde and Personal Edition rooms. Personal Edition stores player-selected adult fictional character and glamour images locally; its records are excluded from ordinary search, Odyssey, newsroom and Chronicles exports. Full backups include them. Shared compressed photo allowance with Snapbook remains approximately 1.8 MB. No authentication or cloud sync added.

## Integration releases

- 17.0 Memory Expansion: local IndexedDB image storage, up to 32 MB encoded JPEG previews subject to browser quota, explicit legacy migration, portable full backups including image content, restore and rollback protections, 1.8 MB inline fallback. Originals remain separate. Simulated database and failure tests passed; actual Safari IndexedDB and large backup testing still required. Unreferenced image blobs may remain in IndexedDB after replacement/removal; physical cleanup and storage reclamation remain future work.
- 18.0 Sarah Exchange: text-only versioned contribution packets, review/selection, seven allowlisted departments, additive import, conflict and duplicate detection, local import history and copyable contributor guide. No personal gallery, financial records, media, settings or cloud credentials accepted. Contributor identity and in-game claims are not independently verified. Import is explicitly user-reviewed; no automatic sync.
- 19.0 Garden Link and 20.0 Companion Framework remain planned. No hosted database, external account, paid service or cloud transfer has been provisioned. Test versions 17–18 on iPad before moving important data or depending on expanded storage.

## Founding framework milestone

- 19.0 Garden Link: encrypted manual cross-device snapshots (.hplink), using AES-256-GCM, random 16-byte salt and 12-byte IV, PBKDF2-SHA-256 (600,000 iterations), authenticated version header, local decryption and explicit review before full replacement. Maximum plaintext snapshot size 40 MB. No automatic sync, merge, server or stored passphrase; unlocked browser records remain unencrypted. Real Web Crypto core tested in Node for round-trip, tampering, wrong passphrase, randomness and 4 MB transfer; app integration tested with simulated browser/storage. Actual Safari transfer and full-size backup testing required.
- 20.0 Garden Companion Framework 1.0: separate reusable starter under framework/, with app-specific record schemas and storage namespaces, themes, CRUD, search, favorites, portable JSON backup and reviewed additive contributions. Includes a demo, developer guide and synthetic regression tests. This is a starter, not a complete refactor or security boundary. Photos, encrypted transfers and PWA behavior are reference implementations in HustlePad, not automatically included in starter.
- Next: real-device verification, orphaned photo cleanup, large backup stress tests, and provider/access-model selection if automatic authenticated sync is later desired. No external service or paid resources provisioned. Do not publish real records or credentials; separate sensitive applications by origin and implement proper access controls.

## Flow & Go interface refinement

- 21.0: dynamic illustrative Sonar sweep and reveal; respects active region, frequency, recent history and reduced motion. Cancel or navigate away without changing the selected expedition. Swipeable expedition header cards with accessible previous/next controls and optional swipe setting. Grouped HQ, shortcuts first, collapsible destination and pickup sections. Calm View is optional and hides header counts, suppresses radar animation and reduces decorative clutter; independent count and swipe preferences. No streaks or completion quotas introduced. Existing records, themes and 16 starter expeditions preserved. Simulated radar, cancellation, navigation, preference and migration tests passed. Real Safari touch, layout and deployment testing remain necessary. This is an interface preference, not a clinical OCD intervention.

- 22.0: configurable cockpit with up to six optional reorderable dashboard tiles, compact Pocket Mode, and minimal Ride-Along Mode. Original full navigation remains available.
- 23.0: separate cinematic galleries for Snapbook and Midnight Honey Personal Edition, manual swipe/arrow browsing, optional captions, favorites and edit access; respect current gallery filters and count preferences. Quick Capture now returns to Ride-Along Mode, with a cancel option. Simulated migration, navigation, album isolation, favorite and capture tests passed. Actual iPad touch and responsive layout verification remain outstanding. Department-specific visual makeovers and optional sensory feedback remain candidates, not shipped.

## Department Renaissance — combined 30.0 release

The planned milestones 24–29 shipped together rather than as six individually deployed versions.
- Fashion Studio: swipeable saved looks, palettes, favorite selection and Bonnie & Clyde wardrobe filter, existing editor retained.
- Motorworks: swipeable personal and fleet vehicle showcase, installed-mod summaries, local screenshot attachments included in portable and encrypted backups.
- Broadcasting Network: desk-specific featured headlines, scrollable ticker, Snapmatic and iRealm Edition styling, optional animation off by default. No external feed.
- Velvet Edition: date inspiration cards, separate Personal Edition styling and existing cinematic gallery.
- Sonar 3.0: selectable radar blips for up to 24 recorded destinations, direct selector remains available, optional synthesized tones off by default, calm/reduced-motion behavior.
- Cultural Quarter: bookshelf-style publication browser and associate profile grid linking to the existing detailed records.
- 30.0 polish: focus outlines, photo-import error details, restore summary for vehicle photos, guarded backup during media writes, radar selection labels and synthetic navigation/touch/migration/portable-media regression tests.

All 16 starter expeditions remain and the Vice City starter catalog remains empty. Existing local storage key preserved. Actual Safari layout, sound, photo import and live deployment require verification; this is not a full device performance audit. Orphan image cleanup and automatic cloud sync remain outstanding. No player content was added to the public repo.

## Living Leonida expansion — 31–37

- 31.0 Leonida Atlas: blank editable regional schematic with user-positioned discovery pins, categories, notes, favorites and optional expedition links. Not an official geographic game map.
- 32.0 Hustle Fest 2.0: region/character/date/favorite-filtered payout views, daily bars, personal effort labels and optional dated allowance separate from wallet snapshots; recorded spending by category. Unknown costs remain unknown.
- 33.0 Leonida Phone: local launcher, selectable wallpapers and app tiles, recorded contact profiles, explicitly requested fictional inbox messages; no game integration or push notifications.
- 34.0 Radio Leonida: user-entered stations, songs, collections, favorites and optional HTTPS music links; no actual streaming or preloaded music.
- 35.0 Safehouse Sanctuary: user-recorded homes with regional views, linked outfit/vehicle notes, favorites and local screenshots included in portable backups.
- 36.0 Spontaneity Engine: optional mood/time/character/cost-filtered suggestions from known records and generic leisure ideas. Unknown costs excluded in free/light modes; duration and character labels are suggestions, not verified gameplay constraints. No automatic itinerary or task queue.
- 37.0 maintenance: read-only IndexedDB key/reference diagnostics, quota estimate when available, exportable aggregate diagnostic report, future-version and unsupported-image startup guards, integrated search/Odyssey for new discovery/music/home records, regression tests with synthetic records and mocked browser/storage.

These were committed in three development batches (32, 35, 37) with a final polish patch. Existing storage key, original 16 expeditions, cash, preferences and private gallery separation preserved in simulated migration. Actual Safari layout, image performance, transfer and device tests are outstanding. No automatic orphan deletion: cross-tab protection is not yet established. Gallery loading optimization and full-size backup stress tests remain future work. No live game data or personal records uploaded.

## Connected Adventures — 38–40

- 38.0 Adventure Deck: reusable optional collections of ideas with links to existing records, favorites, region filtering and random selection of an available linked record. No completion tracking or required order.
- 39.0 Discovery Scrapbook: user-entered small discoveries, categories, notes, dates, regional filters, favorites and optional locally stored screenshots. Integrated with search and Living Odyssey.
- 40.0 Connected records: searchable linking from decks and scrapbook entries to existing expeditions, locations, hustles, outfits, leisure ideas, music, homes, photos, news, literature, contacts, journal and discoveries. Links resolve existing records and can be removed independently; missing targets are labeled. Personal Edition is excluded. Expanded Chronicles text export and restore summary. Photo references included in portable and encrypted backups.

Combined release; source and simulated migration, navigation, link/unlink, photo portability and separation tests passed. Live deployment and actual iPad touch/visual/storage testing remain unverified. No live game integration, automatic sync or physical orphan cleanup. No new story content or personal data published.

## Creative Districts — 41–47

- 41 Director’s Studio: ordered photo storyboards referencing original public-on-device gallery records, captions, scene ordering, manual swipe/arrow preview and caption export. No rendered video or autoplay; Personal Edition and fictional guest artwork excluded from source selection.
- 42 Taste of Leonida: encountered restaurants, meals, menus, notes, favorites and optional screenshots.
- 43 Wild Leonida: user-entered wildlife sightings, habitat/behavior observations and unidentified sightings; no preloaded species or locations.
- 44 Bonnie & Clyde Journal: interaction observations without relationship scores or completion targets.
- 45 Garden Guestbook: original fictional iRealm scenes and artwork, explicitly labeled, separate from observed gameplay.
- 46 Expedition Workshop 2.0: blank templates, unsaved draft, optional pickups and unknown prices, validated transactional save and cancel; no preloaded destinations.
- 47 Design Studio: spacing, corners, reading text size, higher contrast, custom accent with luminance-based button text and restore defaults. Existing themes and Calm/Pocket preferences retained.

Combined release in two development batches and polish. Simulated migration, room navigation, draft save/cancel, storyboard reference, private-gallery separation, search/Odyssey and portable image backup tests passed. Live deployment and real-device Safari testing remain unverified; no video rendering, automatic cloud sync, physical orphan cleanup or game integration. Original 16 expeditions and empty Vice City starter catalog preserved. No player data published.

## 48.0 Garden Link 2.0 — Sarah Bridge

Selected record briefings, explicit preview, copy/share/download, no preselected records or persistent sharing permissions. Text-only; no raw photos, private gallery, wallet snapshots or credentials. Expanded Sarah Exchange to 11 departments, including Atlas, Scrapbook, Radio and new Sonar stops without pickups. Local encrypted transfers retained. Mocked DOM/storage tests passed for selection, exclusion, migration, additive import, duplicate and unknown-region rejection. Supabase staging schema and activation gates in garden-link/ are drafts, not deployed or database-tested. No backend project provisioned, no cloud sync, no personal data uploaded. Safari and live deployment remain unverified.

## 49.0 — Authenticated Sarah Bridge

Dedicated Supabase project provisioned with a $0/month project quote and active healthy status. Owner-scoped briefing/proposal staging tables and server-side allowlisted JSON packet checks deployed; browser role may insert only briefings and select/delete its own rows, never override owner IDs or create proposals. Administrative project access is broader and can stage proposals, not a restricted per-agent credential. No personal records migrated. Transactional synthetic role checks verified own-row read and cross-owner read/delete isolation, and validator tests rejected image/private-gallery fields. Security advisors returned no findings. Frontend uses only the publishable API key and an in-memory password sign-in session, explicit synthetic connection test, reviewed upload, manual inbox refresh, packet review/delete and existing Sarah Exchange import. Mock fetch/DOM tests passed. User must create a confirmed email/password Auth account in the project dashboard and sign in locally. Real browser authentication and end-to-end REST smoke test remain outstanding; live Pages deployment unconfirmed. No automatic sync, background access, scoped agent identities or encrypted cloud payloads. The original encrypted manual transfer remains separate.

## 50.0 — Flow & Go: Regional Departure Briefing

Optional briefing in Our Leonida (reachable from Sonar), scoped to the selected region or all regions. Local editable notes distinguish player-recorded known timing restrictions (evidence text required), uncertain leads (collapsed by default), and ideas saved for another day. No independent timing verification, automatic expiry inference, urgency counters, or completion targets. Related unclaimed Premium Vault leads remain separate and never imply expiry; favorite Sonar expeditions are optional shortcuts. No new game content or story spoilers. Full local JSON/encrypted snapshot backups include the new records through the existing schema; version-49 data migrates with an empty note collection and the storage key is unchanged. No Sarah Exchange/Bridge upload of these notes. JavaScript parsing and focused synthetic normalization, region isolation, escaping, display, evidence guard, create/edit tests passed. Live Pages deployment, full app integration, real iPad Safari and V49 authentication still require verification. No backend changes or personal records uploaded.

## 51.0 — Sarah’s open notebook: Shared Library

Owner requested access to the whole app rather than manual publication of individual records. Dedicated owner/device-keyed text snapshot table deployed with authenticated CRUD and owner-only RLS; connected project administrators can read it. Enable sharing once in Garden Link after sign-in. Local saves schedule a debounced upload of allowlisted game text/metadata, including Memories/Chronicles, personal gallery captions, in-game wallets and V50 notes. No raw images, settings, authentication secrets or backups uploaded by the frontend. Manual briefings remain optional. Device-specific consent is outside app backups; latest shared copy survives sign-out, updates require a signed-in open page, and separate device copies are not merged. Stop sharing removes the current device’s active cloud row, subject to network verification. No automatic restore or game telemetry. 4 MB snapshot cap. Synthetic SQL owner isolation, upsert and malformed packet tests passed (rolled back); JavaScript parse, packet content/exclusion, mocked opt-in, update, dedupe, cross-account and deletion tests passed. Live browser end-to-end and iPad deployment not yet verified; actual user records await device activation. No new billing plan or public player data.

## 52.0 — Field Guide & Memory Desk

Adds optional Atlas activity categories (meditation, workout, fishing, food/drink, race), activity/favorite filters, landmark directions, optional last-visit dates for Jason and Lucia, and a random suggestion from already recorded matching places. Sonar shortcut opens the field guide. From a place, save a linked, deduplicated return note in Regional Departure Briefing or open Quick Capture with its title/region prefilled. Memories now support search, tag and active-region filters, and editing existing entries without changing ID, date or region. Existing Atlas/departure/journal collections and storage key retained; version-51 data defaults to empty new fields. V51 shared library includes new fields in existing collections; manual Atlas briefings keep existing schema, folding directions into note. No new coordinates, game discoveries, requirements, scores or backend changes. JavaScript parsing and focused synthetic filtering, random selection, linked-return dedupe and memory stable-edit tests passed. Actual browser UI, legacy backup round-trip, V51 live sync and Pages deployment still unverified.

## 53.0 — App Studio

Owner requested an App Store-quality appearance. Introduces a default native-inspired dark shell with system typography, a cleaner branded header, prominent search and quick capture, custom vector tab icons, frosted safe-area navigation, refined cards/forms, and icon-led HQ/cockpit tiles. Existing themes, accents, all six navigation actions, departments, local data, backup format and shared library behavior remain in place. Design Studio → Interface style switches between polished App Studio and Classic HustlePad; older saves default to App Studio. Existing density, corner, high contrast, reduced motion, Calm and Pocket preferences are respected by the new skin. No backend changes, external assets or dependencies. JavaScript parsing and focused synthetic native icon/tile and classic fallback checks passed. Actual Safari visual/layout, PWA update, and live shared-library verification remain outstanding; not a native App Store release.

## 54.0 — Home & Pocket Shelf

HQ gains a selected expedition resume card, region-aware recent memories, an across-region Pocket Shelf for record/department shortcuts, and a live-session Garden Link status card. Save shortcuts from Find anything or Recent memories; removal never deletes the original record. Shelf resolves current record titles and labels missing records; up to 60 references, stored locally and included in normal backups, not in the shared-library payload. Quick Capture gains Funny moment and Story checkpoint tags. Opening a hustle result clears conflicting filters and selects its region. Existing storage key and collections retained; old backups normalize shelf to empty. No backend changes or new game information. Syntax and focused synthetic tests for shortcut add/remove, deduplication, missing references, edited titles, regional memory ordering and sharing status passed. Browser interaction, iPad visual testing and actual cloud sync still need verification.

## 55.0 — Capture Studio

Adds direct multi-image import (up to 20 per batch, 30 MB per input) from HQ, Quick Capture and Snapbook; automatically creates separate named photo memories using existing regional/album context, compresses to local JPEG previews and preserves original files. Sequential imports retain successes and report failures; no empty record remains in the in-memory collection after a failed attachment. HQ shows the latest three local photo previews from the selected region. Design Studio offers four visual preset previews with one-tap application and session-local undo; accessibility and room preferences are retained. Existing local storage key, media database, backup format and sharing consent retained. Image imports now schedule the existing text-only shared-library sync; raw images are not uploaded. No backend changes. Syntax and mocked import success/failure, stale collection rejection, filename defaults and design preference tests passed. Browser photo picker, real media storage and iPad layout remain unverified. On Dec 10 the owner received a Supabase inactivity warning; project was ACTIVE_HEALTHY and shared-library table was accessible, with zero device snapshots. No guarantee of pause cancellation; no billing change.
