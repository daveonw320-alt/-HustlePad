# Garden Companion Framework 1.0
A small, reusable local-first starter derived from HustlePad's design. It contains no player records or game-specific seed data. It is a prototype, not a hosted backend or a full refactor of HustlePad.

## Start a companion
1. Copy this folder to a new project. Use a distinct deployment origin for sensitive apps; separate localStorage keys on the same origin are namespacing, not a security boundary.
2. Edit the configuration at the top of app.js: unique app id, title, and the list of departments. A department may have private: true to exclude its entries from general search and contribution imports. This is a UI/data-flow distinction, not authentication.
3. Customize the CSS theme tokens and layout in index.html. Serve over HTTPS or a local development server. Do not use a file preview as a substitute for a browser deployment.
4. Extend the record schema deliberately, add migrations for older versions, and test storage failure, import validation, and recovery before publishing.
5. Keep personal data, media, secrets, exported backups, and access tokens out of any public repository.

## Included
- core.js: configuration, isolated storage key, schema validation, record CRUD, themes, search/favorites, portable JSON backups, corruption recovery, additive contribution review with stable IDs and conflict/deduplication handling.
- app.js and index.html: mobile-friendly starter, record editor, theme picker, search, review/import, restore confirmation.
- tests.mjs: repeatable synthetic tests. Run node framework/tests.mjs from the repository root (Node 18+).
- package.json: native JavaScript modules. No dependencies or backend.

## Extension contract
Record: id, department, title, note, date (YYYY-MM-DD or blank), favorite.
Backup: format garden.companion, appId, version 1, theme, records. Wrong app IDs and unknown schema versions are rejected.
Contribution: format garden.contribution, version 1, appId, stable packet id, claimed source, records array. Each row uses the same record fields except favorite is not imported. Review and explicitly select rows; existing records are never replaced by a contribution. Use synthetic or user-approved text. No unreviewed external feeds. Example is available inside the starter.

## Safety and deployment notes
- The starter uses unencrypted browser storage and JSON backups. It does not yet include HustlePad's IndexedDB photos, Garden Link encrypted transfer, full PWA support, or background sync. These are separate reference implementations in HustlePad's source, not automatically inherited modules.
- Contributor names are self-declared. Do not treat packet data as verified or executable.
- Use app-specific schema and import validation, no invented dates, no forced quotas. Review import conflicts rather than silently overwriting.
- Test Safari/iPad, mobile layout, quota failures, backup recovery and actual installation before calling any new companion production-ready.
- To add private cloud sync, select an authenticated service with server-side access controls, private media, conflict resolution and rollback; obtain explicit authorization before provisioning or moving real data.
