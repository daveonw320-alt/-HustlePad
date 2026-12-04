# Garden Link 2.0 — Sarah Bridge
Version 48: implemented local selective briefing and additive contribution exchange. No network call, account, automatic upload or cloud sync is enabled by this release.

## Use now
HQ → Garden Link → Sarah Bridge. Select individual eligible records (none preselected), review exact plain-text JSON, then copy/share/download to the intended private conversation. All image bytes, private gallery, wallet snapshots, credentials and settings are excluded; selected free-text may still contain sensitive details. Briefings are plain text; full encrypted device transfer remains separate. No persistent sharing grants or saved selections. Exiting the room clears the selection.

Return proposals via Sarah Exchange, format hustlepad.contribution version 1. This release adds atlas, sparks, radio and stops to the existing seven departments. Sonar stops have no pickups and require an existing regionId. Review/selection, conflict detection and additive import still apply. No automatic changes to existing records.

## Candidate backend: Supabase (not provisioned)
schema.draft.sql is a proposed, unexecuted owner-scoped pair of staging tables for briefings and proposals. It is not a complete security implementation, and the SQL currently checks only the envelope, size and record count, not every field. Before any upload, implement server-side strict allowlisted field/type/size validation, including nested pickups, media and private-data exclusions, and use the same strict local importer on every incoming proposal. Do not enable live sync using this draft alone.

Use a dedicated test project, no unrelated Garden or personal data. The public GitHub Pages frontend must never contain a database secret, service-role key, direct database password, session token or actual player payload. Use authenticated owner session for frontend and enforce row-level security at the server. Provider admin/management connections may bypass row-level security; do not represent those as restricted agent identities. A connected management plugin is not a least-privilege end-user data API. Establish project scope and restricted agent read/proposal access before any real data. No auto-apply of agent proposals. No external upload by default.

Before activation: confirm project and cost, configure authentication and session handling, test anonymous denial, cross-user read/insert/delete denial, allowed own-row access, proposal validation, duplicate delivery, revocation, account deletion, export, offline conflicts and rollback using synthetic records. Explicitly approve any real data migration. For now, do not sync full collections, private galleries or raw media.

Reference: https://supabase.com/docs/guides/database/postgres/row-level-security ; https://supabase.com/docs/guides/getting-started/api-keys

## Version 49 update — dedicated backend provisioned

The draft described above is superseded by `schema.v49.sql` in the dedicated HustlePad project. It was applied, checked using synthetic rollback transactions and checked by the security advisor. The frontend now offers manual sign-in and a synthetic upload/read/delete test before permitting explicit publication. Create a confirmed email/password Auth user through the project dashboard, then sign in inside Garden Link. Never send your password to ChatGPT. The browser stores no session credentials in app storage; refresh requires signing in again. Select and review text before publishing. Administrative integration can read published briefings and stage proposals for the signed-in owner's UUID; do not guess the owner or access unrelated projects. Proposals must pass Sarah Exchange review before local import. No private photos, full save or wallet snapshots are uploaded. End-to-end device testing is outstanding, and cloud staging is not end-to-end encrypted or full cross-device synchronization.
