# Changelog

## 0.180.0 — 2026-12-23

- Verified all 501 experimental schema files exported by official
  `@openai/codex@0.180.0` byte-for-byte against clean public tag
  `rust-v0.180.0`, peeled commit `cc8ab2ea5654c15673ca3095fee461c88429a0c3`.
  Relative to `0.179.0`, two files were added, 34 changed and none were removed.
- Added `account/organizationMessages/dismiss` and its Swift response mapping.
  Update exhaustive client request switches for `.accountOrganizationMessagesDismiss`.
  Workspace messages can report a gateway scope and dismissed message ID.
  Dismissal is local to `CODEX_HOME`. No RPC was removed.
- Added `names` filtering and compact pages to `experimentalFeature/list`.
  The OpenAPI bundler now preserves fixed tuple positions in `x-prefixItems`.
  The Swift `ExperimentalFeatureState` codec enforces four ordered fields for
  compact rows and preserves full feature records with display text.
- Agent messages can report their originating file environment. Tool outputs
  can carry a display `kind`, and history can flag steering with `isSteer`.
  Config reads can omit origins, managed OpenTelemetry settings can include
  resource attributes, and feedback uploads can request model data sharing.
  `thread/start` now ignores the Daybreak propagation field and follows the
  configured setting. No existing wire fields were removed or made required.
- Passed idempotent generation, 12 generator tests, the Swift library build,
  all 92 Swift tests, diff checks and exact source-bundle verification.
  `Package.resolved` is unchanged. Exact CLI smoke passed initialization,
  authenticated account, usage and an empty thread list. Temporary credentials
  were removed. A separate Swift probe matched 97 compact and three full rows
  to the ordinary catalog and verified filtering and `excludeOrigins`.
  Turn listing, live dismissals and feedback uploads were not exercised.

## 0.179.0 — 2026-12-18

- Verified all 499 experimental schema files exported by official
  `@openai/codex@0.179.0` against clean public tag `rust-v0.179.0`, peeled
  commit `def35dcf1e9d26e96d542cbe87d9db15d088cb6b`. Eight files changed
  relative to `0.178.0`; none were added or removed.
- Added experimental `isolatedDynamicTools` to thread startup and its response.
  The host requires explicit base/developer instructions; clients can inspect
  the response flag to confirm the requested isolation was applied. Both Swift
  fields remain optional for older servers and omitted/default-false values.
- Managed requirements now expose ordered `workspaceAnnouncements` with stable
  IDs, messages, and optional title/dismiss-button labels. Missing/null lists
  mean no configured announcements. Approval documentation clarifies that a
  sandbox retry retains its `itemId` but receives a separate opaque `approvalId`;
  clients must answer each callback independently.
- Regenerated models and updated compatibility metadata. No RPC was added or
  removed, and no generator or hand-written compatibility repair was needed.
  Added codec coverage for isolated startup flags, old-server omissions, and
  announcement ordering/presentation fields.
- Passed idempotent generation, ten generator tests, the library build, all
  88 Swift tests, diff checks, exact source-bundle verification, and exact CLI
  initialize, authenticated account, usage, and empty thread-list smoke.
  `Package.resolved` is unchanged and temporary smoke credentials were removed.
  Live isolated-thread execution, managed announcement delivery, sandbox retry
  approvals, and turn listing were not exercised.

## 0.178.0 — 2026-12-16

- Verified all 499 experimental schema files exported by official
  `@openai/codex@0.178.0` against clean public tag `rust-v0.178.0`, peeled
  commit `1009efd55b938f3e7c7e04d2ca19e4e54b2d389d`. Four files were added,
  34 changed, and none removed relative to `0.177.4`.
- Added `thread/images/read`, deferred image references, selective deferred
  tool output, and `itemsRevision` cache-consistency guidance. Current history
  responses use `ThreadListEntry` / `ThreadListTurn` with `ThreadListItem`
  instead of `ThreadItemEntry` / `ThreadTurnsListTurn` with `ThreadItem`.
  The old names remain deprecated for older payloads; migrate current response
  consumers and update exhaustive request/metadata switches.
- Added `accountSession/add` browser login and account-switching capability,
  workspace access/deactivation/FedRAMP flags, opt-in workspace roots for
  command/MCP hooks, and `gatewaySpendLimitExceeded`. Turn-start metadata
  documents the WebSocket client-session attribution exception and patch precedence.
- Expanded saved metadata with file edits, agent activity, MCP resources and
  provider attribution, generated-image status, and tool cards for Pages,
  Drive, Sites, browser/computer use, tasks, automations, and environments.
- Repaired both new RPC response-name mappings and preserved flat lifecycle
  timestamps inside inline deferred-image unions. Added full-range `UInt64`
  browser tab IDs and sparse Sites updates that distinguish omission, null,
  and a supplied value for `has_mcp` and `schedule_suggestion`. Sites receipt
  publication fields live in `receipt.publication` while remaining flat on the wire.
- Passed idempotent generation, ten generator tests, the library build, all
  85 Swift tests, diff checks, exact source-bundle verification, and exact CLI
  initialize, authenticated account, usage, and empty thread-list smoke.
  `Package.resolved` is unchanged and temporary smoke credentials were removed.
  New features have codec coverage; live image fetching, account-add login,
  tool execution, and turn listing were not exercised.

## 0.177.4 — 2026-12-13

- Verified all 495 experimental schema files exported by official
  `@openai/codex@0.177.4` against clean public tag `rust-v0.177.4`, peeled
  commit `50c90d2e9294930c2a5ee77eb106498f1e2a096e`.
- No public contract change: the entire experimental export is byte-for-byte
  identical to `0.177.3`. Regenerated the client and updated compatibility
  metadata, retaining the reviewed exporter case-order compatibility overlay.
  No new generator or hand-written compatibility repair was required.
- Passed idempotent generation, nine generator tests, the library build, all
  75 Swift tests, diff checks, and exact CLI initialize, authenticated account,
  usage, and empty thread-list smoke. `Package.resolved` is unchanged and the
  temporary smoke credentials were removed. No live feature execution or
  turn-list coverage is claimed.

## 0.177.3 — 2026-12-12

- Verified all 495 experimental schema files exported by official
  `@openai/codex@0.177.3` against clean public tag `rust-v0.177.3`, peeled
  commit `58a34cdec07973026e933ce8ee6d436df11d22b9`.
- No public contract change: the entire experimental export is byte-for-byte
  identical to `0.177.1`. Regenerated the client and updated compatibility
  metadata, retaining the reviewed exporter case-order compatibility overlay.
  Upstream's bundled default-model and provider capability updates do not
  change the exported RPC schema.
- Passed idempotent generation, nine generator tests, the library build, all
  75 Swift tests, diff checks, and exact CLI initialize, authenticated account,
  usage, and empty thread-list smoke. `Package.resolved` is unchanged and the
  temporary smoke credentials were removed. No live model/provider execution
  or turn-list coverage is claimed.

## 0.177.1 — 2026-12-11

- Verified all 495 experimental schema files exported by official
  `@openai/codex@0.177.1` against clean public tag `rust-v0.177.1`, peeled
  commit `68bee04c62461278e97c4b88a9b04770aaa8539b`.
- No public contract change: the entire experimental export is byte-for-byte
  identical to `0.177.0`. Regenerated the client and updated compatibility
  metadata, retaining the reviewed exporter case-order compatibility overlay.
- Passed idempotent generation, nine generator tests, the library build, all
  75 Swift tests, diff checks, and exact CLI initialize, authenticated account,
  usage, and empty thread-list smoke. `Package.resolved` is unchanged and the
  temporary smoke credentials were removed. No live feature execution or
  turn-list coverage is claimed.

## 0.177.0 — 2026-12-11

- Verified all 495 experimental schema files exported by official
  `@openai/codex@0.177.0` against clean public tag `rust-v0.177.0`, peeled
  commit `bc9a4ef2a0554de1e1f8f31733098cf4879efcab`. Five files changed with
  no additions or removals. RPC methods and response mappings are unchanged.
- `ThreadTurnMetadataRecord` becomes a discriminated union containing steering
  input, inline-image references, attachment paths, and web-search facts.
  Callers using its former single-structure initializer/properties must handle
  the new cases. Metadata preserves client message IDs and unsigned content
  indexes without copying inline-image bytes into the record.
- OpenTelemetry adds the managed `gateway` exporter using its saved OAuth
  login. A narrow generation overlay appends this disjoint string alternative,
  retaining historical Swift `case1`/`case2`/`case3` names and HTTP/gRPC nested
  payloads. Gateway is `case4`. The pristine upstream export stays unchanged.
- Passed idempotent generation, nine generator tests, the library build, all
  75 Swift tests, diff checks, and exact CLI initialize, authenticated account,
  usage, and empty thread-list smoke. New tests cover all four metadata forms,
  the full `UInt32` index boundary, cross-platform attachment paths, exporter
  wire formats, stable historical constructors, and overlay idempotency.
  `Package.resolved` is unchanged and temporary smoke credentials were removed.
  Live gateway export, saved metadata extraction, steering, and turn listing
  were unexercised.

## 0.176.1 — 2026-12-11

- Verified all 495 experimental schema files exported by official
  `@openai/codex@0.176.1` against clean public tag `rust-v0.176.1`, peeled
  commit `75de2b373cf20b75481c3891b40188a36838e73b`.
- No public contract change: the entire experimental export is byte-for-byte
  identical to `0.176.0`. Regenerated the client and updated compatibility
  metadata; no generator or hand-written compatibility repair was required.
- Passed idempotent generation, eight generator tests, the library build, all
  73 Swift tests, diff checks, and exact CLI initialize, authenticated account,
  usage, and empty thread-list smoke. `Package.resolved` is unchanged and the
  temporary smoke credentials were removed. No live feature execution or
  turn-list coverage is claimed.

## 0.176.0 — 2026-12-11

- Verified all 495 experimental schema files exported by official
  `@openai/codex@0.176.0` against clean public tag `rust-v0.176.0`, peeled
  commit `131c5624e2f3e6f26b062c41594b1a53d8eb1981`. Seven files were added,
  39 changed, and none removed. Generation required no wire overrides or
  request/response mapping repairs.
- Adds `fs/createUniqueDirectory`, stdio-only `thread/environment/attach`, and
  paginated `thread/metadata/list` for saved web-search facts and links.
  `ThreadTurnsListResponse.data` now contains `ThreadTurnsListTurn` with an
  optional metadata page instead of `Turn`; update explicitly typed callers.
  Empty metadata pages can still have continuation cursors or unavailable turns.
- Voice settings reads accept optional `spokenLanguage` while preserving
  omitted params; voice options add accents, descriptions, and preview URLs.
  Function-tool specifications can advertise arbitrary `outputSchema` JSON.
  Thread start/resume/fork can select MCP search routing. Turns retain
  `clientTurnId`, MCP status reports the configured HTTP URL, and managed
  requirements can restrict model providers. Plan enums add `hc_consumption`,
  `law`, and `finserv`; exhaustive request and plan switches need new cases.
- Image input paths now use source-computer path strings. MCP elicitation
  numeric schemas drop explicit double formatting. Upstream release notes
  restore manual approval review by default; the exported reviewer's description
  still describes the prior eligible-session behavior. Select explicitly when
  the reviewer matters.
- Passed idempotent generation, eight generator tests, the library build, all
  73 Swift tests, diff checks, and exact CLI initialize, authenticated account,
  usage, and empty thread-list smoke. Tests cover new RPC codecs and response
  mappings, metadata continuation, turn metadata/correlation, voice language and
  accents, and structured tool output schemas. `Package.resolved` is unchanged;
  temporary smoke credentials were removed. Live directory creation, environment
  attachment, metadata reads, voice settings, search routing, provider policy,
  tool execution, approval routing, and turn listing were unexercised.

## 0.175.0 — 2026-12-09

- Verified all 488 experimental schema files exported by official
  `@openai/codex@0.175.0` against clean public tag `rust-v0.175.0`, peeled
  commit `e238de1bcd1053af0d24da373a37391f5dd4df63`. One schema file was
  added, 28 changed, and none removed. Existing RPC methods and response
  mappings are unchanged; no generator or hand-written wire repairs were needed.
- Adds optional `thread/sample.stream` and provisional
  `thread/sample/textDelta` notifications correlated by the original request
  ID. Notification switches must handle the new `threadSampleTextDelta` case;
  the final sample response remains authoritative.
- Account rate-limit reads can select a loaded thread's provider with
  `threadId`. Spend snapshots add `credit`/`usd` units, with credits implied
  when omitted, and document decimal or `unlimited` caps. Managed requirements
  expose `allowLocal`, defaulting to true when omitted by older servers.
- Contract documentation changes environment selection semantics: only a sole
  selection is the default, rather than the first of multiple environments.
  Eligible OpenAI sessions default to automatic approval review; `user`
  explicitly selects manual review.
- Passed idempotent generation, eight generator tests, the Swift library build,
  all 68 Swift tests, diff checks, and exact CLI initialize, authenticated
  account, usage, and empty thread-list smoke checks. New tests cover streaming
  opt-in and omission, string/integer request correlation including `Int64`
  boundaries, provider selection, spend units and legacy omission, and local
  policy values. `Package.resolved` is unchanged and the temporary credential
  copy was removed. Live sampling, provider-specific rate limits, managed
  policy enforcement, environment selection, approval routing, and turn listing
  were unexercised.

## 0.174.0 — 2026-12-04

- Verified all 487 experimental schema files exported by official
  `@openai/codex@0.174.0` against clean public tag `rust-v0.174.0`, peeled
  commit `2d42293d1d32079068f1e4ed8aa70fdbf146ec01`. Three schema files were
  added, 37 changed, and none removed.
- Adds account voice-setting read/write RPCs. Realtime start no longer accepts
  `voice`; its Swift property remains deprecated for historical requests.
  Current servers select voices through the account settings RPCs.
- Dynamic tool calls advertise an optional structured-result format. Their
  mapped response is now `DynamicToolCallResult`: content items, arbitrary
  structured JSON including null, or an error requiring `success: false`.
  A focused override rejects ambiguous replies and preserves all three formats.
  The historical `DynamicToolCallResponse` name aliases the content-items
  payload, and the result keeps `init(contentItems:success:)`; response handlers
  must handle the new result cases. Repaired the renamed response mapping.
- `thread/guardianReview` now requires an explicit `toolCall`, accepts scoped
  `rootEvidence`, and reports whether that evidence was used. Image-generation
  items retain arbitrary per-image metadata. MCP listing can filter tools by
  connector ID, and startup notifications report elapsed time as `UInt64?`.
  Moderation data gains per-input wellbeing labels/scores, MCP hooks gain a
  context spill threshold, and thread deletion accepts verified saved side-chat
  IDs. Hook documentation clarifies MCP-specific spill limits.
- Passed idempotent generation, eight generator tests, the Swift library build,
  all 63 Swift tests, diff checks, and exact CLI initialize, authenticated
  account, usage, and empty thread-list smoke checks. Tests cover dynamic reply
  formats and ambiguity, image metadata, voice RPC payloads, historical voice
  requests, Guardian evidence, and unsigned startup timing boundaries.
  `Package.resolved` is unchanged and the temporary credential copy was removed.
  Live voice settings, dynamic tool execution, Guardian evaluation, moderation,
  MCP filtering, side-chat deletion, and turn listing were unexercised.

## 0.173.0 — 2026-12-02

- Verified all 484 experimental schema files exported by official
  `@openai/codex@0.173.0` against clean public tag `rust-v0.173.0`, peeled
  commit `fcff6f6317b59220fa4a928b10c8f75cc706960d`. One schema file was
  added, ten changed, and none removed. Ordinary RPC mappings are unchanged.
- Adds optional file sizes to `fs/getMetadata`, command/MCP hook `onFailure`
  policies, a config-server gateway OAuth target, and the dedicated startup
  OAuth handoff payload. The SDK includes that payload model but does not
  orchestrate the separate `--startup-oauth` connection. Turn start/steer docs
  clarify replacement, omission, and clearing of additional context.
- `ThreadGuardianReviewResponse.assessment` is now required and non-null;
  Swift response constructors must supply it. Upstream removes
  `Config.client_search_provider` and `WebSearchProvider`; the Swift overlay
  retains the deprecated field and enum for historical configuration.
  A focused metadata override preserves the full `UInt64` range for
  `sizeBytes`, including values above `Int64.max`, and keeps existing fields,
  initializer arguments, and coding keys.
- Passed idempotent generation, seven generator tests, the Swift library build,
  all 54 Swift tests, diff checks, and exact CLI initialize, authenticated
  account, usage, and empty thread-list smoke checks. Tests cover unsigned size
  boundaries, absent/null sizes, hook policies, required Guardian assessments,
  startup OAuth payloads, and historical search-provider data.
  `Package.resolved` is unchanged and the temporary credential copy was removed.
  Live startup OAuth, hook enforcement, Guardian execution, filesystem RPCs,
  and turn listing were unexercised.

## 0.172.0 — 2026-11-24

- Verified all 483 experimental schema files exported by official
  `@openai/codex@0.172.0` against clean public tag `rust-v0.172.0`, peeled
  commit `3d86e43b075adeba2193ec5c22ac92f55afd82e6`. Thirty-two schema files
  changed, with no additions or removals. RPC mappings are unchanged.
- Bedrock setup and login accept optional `providerId` selection, including
  `amazon-bedrock-runtime`; omission retains the server's Mantle default.
  Model discovery gains Daybreak availability. Thread creation can request a
  Daybreak propagation opt-out, thread metadata reports enrollment, and
  `thread/sample` can override the model. The exported config definitions gain
  per-tool `approvals_reviewer`; upstream `AppsConfig` still lacks a typed
  per-app map, so this does not add a typed per-tool configuration API.
- Realtime history replaces `sessionEndInputSaved` with `sessionInputSaved`
  and a required `reason` of `chunk` or `sessionEnd`. Consumers must handle the
  new Swift union case. The compatibility overlay retains the historical case
  and its deprecated payload without changing the pristine export. Extended
  known error handling for API-key, project, and organization spend limits.
- Passed idempotent generation, seven generator tests, the Swift library build,
  all 47 Swift tests, diff checks, and exact CLI initialize, authenticated
  account, usage, and empty thread-list smoke checks. Tests cover both realtime
  reasons, historical event decoding, Bedrock provider selection and omission,
  and known spend-limit errors. `Package.resolved` is unchanged and the
  temporary credential copy was removed. Live Bedrock authentication, Daybreak
  enrollment, sampling, realtime calls, and turn listing were unexercised.

## 0.171.0 — 2026-11-20

- Verified all 483 experimental schema files exported by official
  `@openai/codex@0.171.0` against clean public tag `rust-v0.171.0`, peeled
  commit `ccf9be8cc458bd6b8336fe84d68d8893f2691a5e`. Six schema files were
  added, two removed, and 47 changed.
- Adds streaming thread search, cancellation of regular and streaming searches,
  partial search notifications, realtime history listing, and default provider
  selection. Realtime items gain frames, turn-input acceptance, saved session-end
  input, and observation timestamps. MCP requests, status, elicitation, and call
  history gain optional environment registration IDs. Thread listing accepts
  an ID filter. Account updates can report workspace routing readiness, and
  managed OpenTelemetry requirements can specify header refresh helpers.
- The upstream contract removes `currentTime/read` and `Project.position`.
  The Swift compatibility overlay retains deprecated clock models and the
  optional position field for historical data. Realtime item switches must
  handle the new variants. Added the known `bioPolicy` error and repaired three
  request-to-response mappings using the exact protocol declarations.
- Passed idempotent generation, seven generator tests, the Swift library build,
  all 45 Swift tests, diff checks, and exact CLI initialize, authenticated
  account, usage, and empty thread-list smoke checks. Tests cover retained clock
  and project data, MCP environment IDs, and realtime observation metadata.
  `Package.resolved` is unchanged and the temporary credential copy was removed.
  Live streaming search, realtime voice, provider writes, and turn listing
  were unexercised.

## 0.170.0 — 2026-11-18

- Verified all 479 experimental schema files exported by official
  `@openai/codex@0.170.0` against the clean public tag `rust-v0.170.0`, peeled
  commit `29eb79e9866b3262a777fdf8195c1b9e63684c91`. Twenty-seven schema files
  changed, with no additions or removals.
- The recovered-answer `AgentMessageDisplay` object with an `action` field is
  replaced by a versioned `mode` union with `show`, `hide`, and `block` variants.
  Swift consumers now switch on these variants. User verification responses
  can include optional `biometricType` metadata outside the signed proof.
  The Guardian review documentation also clarifies history reuse and retry
  behavior. RPC mappings are unchanged.
- Passed idempotent generation, four generator tests, the Swift library
  build, all 42 Swift tests, diff checks, and exact CLI initialize, account,
  usage, and empty thread-list smoke checks. The Swift tests cover tagged
  display round trips and verification responses with and without metadata.
  `Package.resolved` is unchanged and the temporary credential copy was removed.
  Live moderation, native verification, and turn listing were unexercised.

## 0.169.1 — 2026-11-18

- Verified all 479 experimental schema files exported by official
  `@openai/codex@0.169.1` against the clean public tag `rust-v0.169.1`, peeled
  commit `c376cf7396eff83ce4c6ac61b9553df142e7a0be`.
- No public app-server contract change from 0.169.0. The schema and Swift
  mappings are identical. Updated compatibility and OpenAPI version metadata.
- Passed idempotent generation, four generator tests, the Swift library
  build, all 40 Swift tests, diff checks, and exact CLI initialize, account,
  usage, and empty thread-list smoke checks. `Package.resolved` is unchanged.
  The temporary credential copy was removed. Turn listing was unexercised.

## 0.169.0 — 2026-11-13

- Verified the official macOS arm64 CLI archive digest and all 479 experimental
  schema files against public tag `rust-v0.169.0`, commit
  `d32063f96c2dff1dc96af839b3952abb6acfeda4`.
- Adds `account/securitySetup/read` and `thread/prepareApprovedPlan`,
  provider-scoped gateway OAuth with optional device authorization, account IDs,
  attached-thread filters, thread and turn environment settings, agent-message
  moderation metadata, queue metadata, and MCP tool-output deferral. Five schema
  files were added, 51 changed, and none removed.
- Gateway OAuth read/login requests accept typed optional parameters; the
  no-parameter Swift call remains available. Added the security-setup response
  mapping and the known `inferenceHookDenied` error. Function-call outputs can
  now carry audio file IDs; the audio override preserves the discriminator and
  both representations. Handle optional `audioUrl` and `fileId` on these outputs.
- Passed idempotent generation, four generator tests, the Swift library build,
  all 40 Swift tests, diff checks, and exact CLI initialize/account/usage/empty
  thread-list smoke checks. `Package.resolved` is unchanged and the temporary
  smoke credential was removed. No live OAuth, audio inference, or turn-list
  coverage is claimed.

## 0.168.0 — 2026-11-13

- Verified the official macOS arm64 CLI archive digest and all 474 experimental
  schema files against public tag `rust-v0.168.0`, commit
  `9480ec100c3edee9fc69172e8e80a4730444094d`.
- Adds `modelProvider/list` and `modelProvider/config/write`, account-scoped
  thread listing/search, optional thread item output deferral, completed-item
  token counts, MCP resource-read metadata, and client search-provider config.
  Four schema files were added, 13 changed, and none removed.
- Provider configuration patches use `ProviderSetting` to distinguish
  `.unchanged` (omit), `.clear` (null), and `.set(value)`. This prevents
  generated optional strings from silently dropping explicit clears.
- Passed idempotent generation, four generator tests, Swift library build,
  all 38 Swift tests, diff checks, and exact CLI initialize/account/usage/empty
  thread-list smoke checks. `Package.resolved` is unchanged and the temporary
  smoke credential was removed. No live provider writes or turn-list coverage
  were exercised.

## 0.167.2 — 2026-11-12

- Schema provenance: exported the experimental contract with the official
  macOS arm64 CLI asset for `rust-v0.167.2`, verified its SHA-256 against
  GitHub release metadata, and checked all 470 files byte-for-byte against
  the clean source bundle at `ce21072c90d32c40af7a55b60b2fb35c84a43a6a`.
- No public app-server contract change from 0.167.1. The exported schema and
  generated Swift mappings are unchanged; updated version metadata only.
  The [upstream patch](https://github.com/openai/codex/releases/tag/rust-v0.167.2)
  enables incremental tool updates by default on Google Cloud Vertex AI.
- Verification: idempotent generation, four generator tests, the Swift library
  build, all 35 Swift tests, diff checks, and unchanged `Package.resolved` passed.
  The exact official CLI passed initialize, account, usage, and empty thread-list
  smoke checks. No turn-list or Vertex AI inference coverage is claimed; the
  temporary credential copy was removed.

## 0.167.1 — 2026-11-11

- Schema provenance: exported the experimental contract using official
  `@openai/codex@0.167.1` and verified all 470 files byte-for-byte against the
  clean public `rust-v0.167.1` source bundle at
  `0a94398fa60c4fac0e7659e4213a0a36e613dd46`.
- No public app-server contract change from 0.167.0. All exported schema files
  and generated Swift mappings are unchanged; updated compatibility metadata
  and the generated OpenAPI version.
- Verification: idempotent generation, four generator tests, the Swift library
  build, all 35 Swift tests, diff checks, and unchanged `Package.resolved` passed.
  The exact official CLI passed initialize, account, usage, and empty thread-list
  smoke checks; no turn-list coverage is claimed. The temporary credential copy
  was removed.

## 0.167.0 — 2026-11-06

- Schema provenance: the experimental export from official `@openai/codex@0.167.0`
  matches all 470 files byte-for-byte against clean public tag `rust-v0.167.0`,
  peeled commit `086ccc833bc9cf01024ad2dd6af7dbd421b6bf9a`.
- Contract: three schema files added, none removed, and 39 existing files changed.
  Adds `thread/guardianReview` with allow/deny assessments and
  `thread/section/changed` notifications. Guardian review subscribes the connection
  to the thread until unsubscribe or disconnect. Adds `humanCommand` approvals
  and the opt-in `requiredHumanApproval` capability, sampling cancellation
  interruption overrides, and managed OpenTelemetry SSE-delta logging policy.
  Audio inputs and content items can carry file IDs instead of URLs/inline data.
- Swift compatibility: narrow audio overrides preserve the discriminator that
  the pinned generator drops beside `anyOf`, retaining URL-only, file-ID-only,
  and combined representations. The historical URL initializer remains available.
  URL fields are now optional; encoding/decoding rejects audio with neither
  representation. Existing approval cases retain their string-enum API; exhaustive
  switches must handle `humanCommand`. Only advertise `requiredHumanApproval`
  when the client can present approvals to a person and return one-time decisions.
- Verification: exact source-bundle verification, idempotent generation, four
  Python generator tests, library build, all 35 Swift tests, `git diff --check`,
  and unchanged `Package.resolved` passed. Audio tests cover both union envelopes,
  all output representations, invalid empty payloads, and historical constructors.
  Smoke against the exact official CLI passed initialize, account, usage, and
  empty thread-list calls in an isolated authenticated home. No turn-list,
  Guardian-model, or audio-inference coverage is claimed; the temporary copied
  credential was removed afterward.

## 0.166.0 — 2026-11-01

- Schema provenance: the experimental export from official `@openai/codex@0.166.0`
  matches all 467 checked-in schema files byte-for-byte against clean public tag
  `rust-v0.166.0`, peeled commit `6ff1e1ca3b30fc8b914720681fcf5fe62e95f856`.
- Contract: seven schema files added, none removed, and 38 existing files changed.
  Adds Google Cloud setup and account-session listing/switching, workspace names,
  managed OpenTelemetry requirements, item start/completion timestamps, image
  generation IDs, native usage in USD micros, and process output-drain status.
  Hook queries gain thread context; hook metadata gains environment context.
  Adds the known `policyCapacityUnavailable` error. Upstream removes detached
  review delivery; callers must use the remaining inline mode.
- Swift compatibility: adds three explicit response-name mappings. The bundler
  moves shared object properties into each discriminated-union payload, preserving
  timestamps and the already-required MCP `serverName`/`threadId` plus optional
  `turnId` that older generated models dropped. MCP payload constructors now
  require that context. The image override retains timestamps and generation IDs.
  Existing deprecated APIs and unknown-error handling remain available.
- Verification: idempotent generation, exact source-bundle verification, all four
  Python generator tests, library build, all 31 Swift tests, `git diff --check`,
  and unchanged `Package.resolved` passed. Coverage includes large millisecond
  timestamps, image IDs, both account-switch response shapes, response mappings,
  MCP context round-trips, and the new known error. Exact-CLI smoke passed
  initialize, account, usage, and empty thread-list calls in an isolated
  authenticated home; no turn-list or live Google Cloud inference coverage is
  claimed. The copied credential was removed afterward.

## 0.165.0 — 2026-11-01

- Schema provenance: the experimental export from official `@openai/codex@0.165.0`
  matches all 460 files byte-for-byte against clean public tag `rust-v0.165.0`,
  peeled commit `360319d8dee62d87e2d59fc0c21805d79519cfed`.
- Contract: two schema files added, none removed, and 27 existing files changed.
  Adds `thread/memory/read`, Google Cloud account representation, and the known
  `modelNotFound` error. Forks can attach to their source; thread listing can
  filter attached threads. Network requirements gain review domains, and thread
  sampling accepts a thread source.
- Swift compatibility: the smoke CLI handles the new Google Cloud account case;
  the error-info override exposes `modelNotFound` as a known string error while
  preserving unknown-error fallback. Existing image and deprecated-API
  compatibility layers remain available. Exhaustive account/error switches
  must handle the new cases.
- Verification: idempotent generation, source-bundle verification, two Python
  normalization tests, library build, all 29 Swift tests (including Google Cloud
  account round-trip and the new known error), `git diff --check`, and unchanged
  `Package.resolved` passed. Exact-CLI smoke passed initialize, account, usage,
  and empty thread-list calls in an isolated authenticated home. No turn-list
  or live Google Cloud inference coverage is claimed; the copied credential
  was removed afterward.

## 0.164.0 — 2026-11-01

- Schema provenance: the experimental export from official `@openai/codex@0.164.0`
  matches all 458 files byte-for-byte against clean public tag `rust-v0.164.0`,
  peeled commit `6aaac694803004a63c6f393d153c96d22521a6b9`.
- Contract: six schema files added, none removed, and 39 existing files changed.
  Adds `feedback/save`, `thread/sample`, and `thread/sample/cancel`; managed
  storage requirements; pre/post model-request hooks; SCI plan types; MCP tool-list
  metadata; voice-session IDs; prediction MCP controls; and per-turn Responses
  metadata patches. Image items support a durable file ID or inline result and
  record their input images.
- Swift compatibility: a focused image-item override preserves common fields
  that the pinned OpenAPI generator otherwise drops beside `anyOf`. Both output
  representations round-trip, including migration responses containing both.
  `result` is now optional: callers must handle `fileId`-only items. Encoding
  and decoding reject items with neither representation. Existing deprecated
  APIs remain available; exhaustive switches must cover new enum cases.
- Verification: idempotent generation, source-bundle verification, two Python
  normalization tests, library build, all 28 Swift tests (including three image
  output variants and missing-output validation), `git diff --check`, and
  unchanged `Package.resolved` passed. Exact-CLI smoke passed initialize, account,
  usage, and empty thread-list calls in an isolated authenticated home; no
  turn-list coverage is claimed. The initial smoke build was invalidated by a
  concurrent idempotency rewrite; the serial retry passed. Copied credentials
  were removed after both attempts.

## 0.163.0 — 2026-11-01

- Schema provenance: the experimental export from official `@openai/codex@0.163.0`
  matches all 452 files byte-for-byte against clean public tag `rust-v0.163.0`,
  peeled commit `83086188ae0614bd882818ff1aa23f3194962012`.
- Contract: five schema files added, none removed, and 14 existing files changed.
  Adds `thread/items/read`, `thread/readState/update`, and
  `thread/readState/changed`, durable thread read states, and thread-list exclusions.
  Realtime voice metadata gains the v3 catalog and 16 voices. Forks gain prediction
  mode; tool outputs gain retention metadata. Raw text/message items gain
  annotations, log probabilities, encrypted content, and status fields.
- Swift compatibility: updates current compatibility metadata and retains existing
  deprecated APIs and lossless unknown-error handling. No generator repair needed.
  Exhaustive switches must handle the added RPC, notification, and voice cases.
- Verification: generation was idempotent; source-bundle verification, two Python
  normalization tests, `swift build --target AppServerClient`, all 26 Swift tests,
  `git diff --check`, and unchanged `Package.resolved` passed. Smoke against the
  exact official CLI passed initialize, account, usage, and empty thread-list
  calls in an isolated authenticated home. No turn-list coverage is claimed;
  the copied credential was removed afterward.

## 0.162.1 — 2026-10-14

- Schema provenance: the experimental export from official `@openai/codex@0.162.1`
  matches all 447 files byte-for-byte against clean public tag `rust-v0.162.1`,
  peeled commit `092d3acd6bec3e3a14bdc7e7a2810ab628ab759d`.
- Contract: no public contract change from 0.162.0; no schema files or wire
  definitions changed. Upstream fixes multiline asynchronous-question rendering
  and background-server compatibility checks for explicit CLI feature overrides.
- Swift compatibility: updates current compatibility metadata while retaining
  deprecated APIs and lossless unknown-error handling. No generator repair needed.
- Verification: generation was idempotent; source-bundle verification, two Python
  normalization tests, `swift build --target AppServerClient`, all 26 Swift tests,
  `git diff --check`, and unchanged `Package.resolved` passed. Smoke against the
  exact official CLI passed initialize, account, usage, and empty thread-list
  calls in an isolated authenticated home. No turn-list coverage is claimed;
  the copied credential was removed afterward.

## 0.162.0 — 2026-10-14

- Schema provenance: the experimental export from official `@openai/codex@0.162.0`
  matches all 447 files byte-for-byte against clean public tag `rust-v0.162.0`,
  peeled commit `c1382380de69521303b416720a52f42d51af6248`.
- Contract: two schema files added, none removed, and 34 existing files changed.
  Adds paginated `thread/attachmentOwner/list`, environment skill configuration,
  browser extension requirements, and independent speed-mode capability metadata.
  Turns gain optional root/parent identifiers; subagent activity gains model and
  reasoning metadata. Adds `partial_answer` message phase and `additional_tools`
  response items; skill paths use the legacy-app-path string representation.
  Misalignment details gain a nullable review target.
- Swift compatibility: the removed `namespaceTools` provider capability remains
  an optional deprecated property in the separate compatibility overlay, with
  historical/current response coverage. The upstream JSON Schema export is
  unchanged by this overlay. Existing deprecated APIs and the lossless error-info
  override are retained. Exhaustive enum switches must handle the added cases.
- Verification: generation was idempotent; source-bundle verification, two Python
  normalization tests, `swift build --target AppServerClient`, all 26 Swift tests,
  `git diff --check`, and unchanged `Package.resolved` passed. Smoke against the
  exact official CLI passed initialize, account, usage, and empty thread-list
  calls in an isolated authenticated home. No turn-list coverage is claimed;
  the copied credential was removed afterward.

## 0.161.0 — 2026-10-14

- Schema provenance: the experimental export from official `@openai/codex@0.161.0`
  matches all 445 files byte-for-byte against clean public tag `rust-v0.161.0`,
  peeled commit `979011409de0a60b52f179721948e65531d26144`.
- Contract: five schema files added, none removed, and 28 existing files changed.
  Adds `thread/prediction/request`, `thread/prediction/updated`, and
  `account/bedrock/checkGovCloudRequirements`. Goal mutations gain optional
  user/automatic provenance; MCP OAuth responses/notifications gain nullable
  login IDs. Error info now accepts unknown string/object variants.
- Swift compatibility: added the GovCloud response-name override and normalize
  JSON Schema multi-type arrays into disjoint OpenAPI alternatives. A focused
  error-info override preserves known case names and nested payload APIs while
  losslessly retaining unknown errors. Exhaustive switches must handle the new
  `unknown` case. Existing deprecated compatibility APIs remain available.
- Verification: generation was idempotent; source-bundle verification, two Python
  normalization tests, `swift build --target AppServerClient`, all 25 Swift tests,
  `git diff --check`, and unchanged `Package.resolved` passed. Smoke against the
  exact official CLI passed initialize, account, usage, and empty thread-list
  calls in an isolated authenticated home. No turn-list coverage is claimed;
  the copied credential was removed afterward.

## 0.160.1 — 2026-10-14

- Schema provenance: the experimental export from official `@openai/codex@0.160.1`
  matches all 440 files byte-for-byte against the clean public tag
  `rust-v0.160.1`, peeled commit `d27764b82f7118f674371e6d6e76271d9d606edb`.
- Contract: no public contract change from 0.160.0; no schema files or wire
  definitions changed. The upstream patch preserves Windows executor startup
  environment variables for remote stdio MCP servers.
- Swift compatibility: includes the reviewed deprecated-API additions from
  main: removed rollback requests fail before sending, and historical plugin
  models and Windows sandbox fields remain Codable. Published 0.160.0 is unchanged.
  Updated current compatibility references; no generator repair was needed.
- Verification: generation was idempotent; `swift build --target AppServerClient`,
  all 22 `swift test` cases, `git diff --check`, and unchanged `Package.resolved`
  passed. The first build was invalidated by a concurrent idempotency rewrite;
  the serial retry passed. Smoke against the exact official CLI passed initialize,
  account, usage, and empty thread-list calls in an isolated authenticated home.
  No turn-list coverage is claimed; the copied credential was removed afterward.

## Unreleased — source compatibility

- Retain deprecated `thread/rollback` request/params/response symbols removed
  in Codex 0.156.0. Sending the request fails locally with
  `AppServerClientError.unsupportedMethod` without any transport write.
- Retain historical plugin extension types and `PluginSummary.extensions`
  removed in Codex 0.158.0, plus the Windows private-desktop requirement
  removed in 0.156.0. Preserve historical Codable data; absent fields stay nil.
- Keep the compatibility overlay separate from the unchanged exact public
  0.160.0 JSON Schema export. Current/future upstream definitions take
  precedence. Published stable tags remain immutable.
- Generated structs/properties and rollback aliases emit deprecation warnings.
  The plugin entrypoint union has deprecated documentation/payload types;
  the pinned generator does not annotate union enums themselves.
- Verification: library build, all 22 Swift tests, both generator tests,
  idempotent regeneration, unchanged `Package.resolved` and upstream
  `JSONSchema/`, and the exact official 0.160.0 CLI smoke gate passed
  (initialize/account/usage/empty thread-list; no turn-list coverage).

## 0.160.0 — 2026-10-04

- Schema provenance: official `@openai/codex@0.160.0` experimental export,
  verified byte-for-byte against all 440 files in the clean stable public
  `rust-v0.160.0` source bundle at peeled commit
  `a956835d020762cb2b570053af06f643a11c0ecc`.
- Contract: no public contract change from 0.159.3; all schema files and
  generated request mappings are unchanged. Upstream includes queued-message
  reconnection fixes, SQLite initialization improvements, and provider
  catalog corrections without changing the exported API shape.
- Swift compatibility: updated version metadata; no new compatibility fixes.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 17 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.159.3 — 2026-10-04

- Schema provenance: official `@openai/codex@0.159.3` experimental export,
  verified byte-for-byte against all 440 files in the clean stable public
  `rust-v0.159.3` source bundle at peeled commit
  `01fc69f4026735edfdf6789820549727a4867b11`.
- Contract: no public contract change from 0.159.2; all schema files and
  generated request mappings are unchanged. Upstream adds optional account
  security setup reminders for eligible local ChatGPT sessions without
  changing the exported API shape.
- Swift compatibility: updated version metadata; no new compatibility fixes.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 17 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.159.2 — 2026-10-04

- Schema provenance: official `@openai/codex@0.159.2` experimental export,
  verified byte-for-byte against all 440 files in the clean stable public
  `rust-v0.159.2` source bundle at peeled commit
  `ff6aec96948b70d94983af2641a6b67c94faeff5`.
- Contract: no public contract change from 0.159.1; all schema files and
  generated request mappings are unchanged. Upstream suppresses background
  console-window flashing on Windows without changing the exported API shape.
- Swift compatibility: updated version metadata; no new compatibility fixes.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 17 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.159.1 — 2026-10-04

- Schema provenance: official `@openai/codex@0.159.1` experimental export,
  verified byte-for-byte against all 440 files in the clean stable public
  `rust-v0.159.1` source bundle at peeled commit
  `8e68a98ef03cdde76d2e6800791ebdf1b3b95b24`.
- Contract: no public contract change from 0.159.0; all schema files and
  generated request mappings are unchanged. Upstream updates its bundled and
  Bedrock model catalogs without changing the exported API shape.
- Swift compatibility: updated version metadata, retaining the tested
  string/item-anchor cursor representation; no new compatibility fixes.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 17 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.159.0 — 2026-10-04

- Schema provenance: official `@openai/codex@0.159.0` experimental export,
  verified byte-for-byte against all 440 files in the clean stable public
  `rust-v0.159.0` source bundle at peeled commit
  `687a119f0fcaace47e1f1abcc77cec6c813fd6da`.
- Contract: `thread/items/list` cursors now accept an opaque string or a tagged
  item anchor. Adds optional MCP server-name filtering and the
  `tooManyDenials` error value. No RPCs, schema files, or definitions were
  removed; opaque string cursors remain valid on the wire.
- Swift compatibility: the item cursor parameter now takes a generated
  `ThreadItemsListCursor`, a source-level change for callers passing strings
  directly. Use `.init(value1: cursorString)` for an opaque cursor or
  `.init(value2: .init(itemId: itemID, _type: .item))` for an anchor.
  Added a serialization/decode regression test covering both complete request
  payloads. No generator or handwritten model repair was required.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 17 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.158.0 — 2026-10-04

- Schema provenance: official `@openai/codex@0.158.0` experimental export,
  verified byte-for-byte against all 440 files in the clean stable public
  `rust-v0.158.0` source bundle at peeled commit
  `064c6b8c737f5b41d171fdda80bd9ef10ad06eb3`.
- Contract: removes `PluginSummary.extensions` and the eight plugin-extension
  schema definitions introduced in 0.157.0, including their generated Swift
  models. Adds optional `EnvironmentAddParams.authBearerToken` for secure or
  loopback executor connections, `PlanType.promax`, and the
  `flexUnavailable` error value. No RPCs or exported schema files were removed.
- Swift compatibility: regenerated the breaking plugin-model removal and new
  authentication/error/plan fields. Existing source compiles without additional
  handwritten compatibility fixes; gateway OAuth mappings remain covered.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 16 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.157.1 — 2026-10-04

- Schema provenance: official `@openai/codex@0.157.1` experimental export,
  verified byte-for-byte against all 440 files in the clean stable public
  `rust-v0.157.1` source bundle at peeled commit
  `36650394c5b38c2990ccf2a3457165ca3e9d9726`.
- Contract: no public contract change from 0.157.0; all schema files and
  generated request mappings are unchanged. The official upstream patch release
  does not identify additional release highlights.
- Swift compatibility: updated version metadata, retaining the tested gateway
  OAuth response mappings; no new compatibility fixes.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 16 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.157.0 — 2026-10-04

- Schema provenance: official `@openai/codex@0.157.0` experimental export,
  verified byte-for-byte against all 440 files in the clean stable public
  `rust-v0.157.0` source bundle at peeled commit
  `00c972ed5d6ff6499317fd41b7f23605b8e6850d`.
- Contract: adds `account/gatewayOAuth/read`, `login`, and `cancel` RPCs
  plus `account/gatewayOAuth/changed`; initialization gains
  `explicitGatewayOauth`. Adds optional MCP resource targets (with required,
  nullable link IDs), MCP HTTP origins, structured plugin extensions and
  entrypoints, int64 item start/completion timestamps, and realtime backend
  reasoning status. No existing RPCs, schema files, or wire fields were removed.
- Swift compatibility: adds narrow generator response mappings for the three
  gateway OAuth RPCs and compile-time regression coverage in the response-type
  test. Regenerated null-parameter request support and all new models; existing
  handwritten wire overrides remain unchanged.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 16 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.156.1 — 2026-10-04

- Schema provenance: official `@openai/codex@0.156.1` experimental export,
  verified byte-for-byte against all 436 files in the clean stable public
  `rust-v0.156.1` source bundle at peeled commit
  `b412ff32c417f855c2b2d1581b77058eed87c84b`.
- Contract: no public contract change from 0.156.0; all schema files and
  generated request mappings are unchanged. Upstream updates its model catalog
  and rate-limit recommendations; these do not alter the exported API shape.
- Swift compatibility: updated version metadata; no new compatibility fixes.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 16 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.156.0 — 2026-10-04

- Schema provenance: official `@openai/codex@0.156.0` experimental export,
  verified byte-for-byte against all 436 files in the clean stable public
  `rust-v0.156.0` source bundle at peeled commit
  `fe74a774532af67b5a4a3dec03ce9469e17f89af`.
- Contract: removes `thread/rollback` and its request/response models;
  `thread/revert` remains available. Adds `rollout/compress`, file-ID image
  inputs alongside URL inputs, disabled plugin IDs, resume collaboration mode,
  workspace account routing, managed login/provider requirements, program
  access controls, MCP app UI/capabilities, verification enrollment keys,
  elicitation metadata, and plugin onboarding skills.
  Removes `windowsSandboxPrivateDesktop` from requirements; sandbox
  implementations now use `WindowsSandboxImplementation`, adding `mxc`.
- Swift compatibility: regenerated models and request mappings, including the
  breaking rollback removal and image-union constructors. Existing URL wire
  forms remain valid, and the handwritten local-image input builder is
  unchanged and tested. No generator or override repairs were needed.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 16 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.155.1 — 2026-10-04

- Schema provenance: official `@openai/codex@0.155.1` experimental export,
  verified byte-for-byte against all 437 files in the clean stable public
  `rust-v0.155.1` source bundle at peeled commit
  `be2951ea34f0d295ed0becf97079f92fa5f6950e`.
- Contract: no public contract change from 0.155.0; all schema files and
  generated request mappings are unchanged. Upstream restores the TUI's
  default reasoning summary to none for providers that do not support it.
- Swift compatibility: updated version metadata; no new compatibility fixes.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 16 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI using an isolated
  authenticated home; the copied credential was removed afterward.
  No turn-list or downstream iOS coverage is claimed.

## 0.155.0 — 2026-10-04

- Schema provenance: official `@openai/codex@0.155.0` experimental export,
  verified byte-for-byte against all 437 files in the clean stable public
  `rust-v0.155.0` source bundle at peeled commit
  `f0a1b8f0849d90960bc406b848f32e5a129b0457`.
- Contract: adds `memory/status`, `thread/attachment/add`,
  `thread/attachment/list`, `thread/attachment/remove`,
  `thread/attachment/updated`, and `userVerification/cancel`.
  Feedback uploads gain an optional prompt hash. Eleven schema files were added;
  no files or RPCs were removed, and existing wire fields retain their names
  and types. Upstream also introduces experimental voice conversations and
  native MCP verification on supported builds.
- Swift compatibility: regenerated the request/response mappings and models,
  retaining the tested MCP verification-mode override from 0.154.0.
  No new generator or handwritten type repairs were needed.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 16 `swift test` cases, `git diff --check`, and unchanged
  `Package.resolved` passed. Initialize, account, usage, and empty thread-list
  smoke calls passed against the exact official CLI in an isolated authenticated
  home; the copied credential was removed afterward. No turn-list or downstream
  iOS coverage is claimed.

## 0.154.0 — 2026-10-04

- Schema provenance: official `@openai/codex@0.154.0` experimental export,
  verified byte-for-byte against all 426 files in the clean stable public
  `rust-v0.154.0` source bundle at peeled commit
  `6b9826e3aa83b1a5947db50f4332cb9c65f1b340`.
- Contract: adds the four `userVerification/*` RPCs and the
  `openai/userVerification` MCP elicitation mode, typed optional
  `account/rateLimits/read` parameters, application network requirements,
  browser WebMCP requirements, thread environments/originator/Daybreak metadata,
  ordinary-usage eligibility, quota model aliases, MCP discovery errors, and
  durable reasoning configuration items. Detached reviews are deprecated.
  No schema files or RPCs were removed. Approval paths retain their string
  wire representation while accepting target-native paths.
- Swift compatibility: extends the handwritten MCP elicitation override with
  the user-verification case and tests its full wire round trip.
  `AccountRateLimitsRead.Params` is now `GetAccountRateLimitsParams?`;
  exhaustive MCP-mode switches must handle `userVerification`.
- Verification: generation, `swift build --target AppServerClient`, all
  16 `swift test` cases, `git diff --check`, and unchanged `Package.resolved`
  passed. Initialize, account, usage, and empty thread-list smoke calls passed
  against the exact official CLI in an isolated authenticated home; the copied
  credential was removed afterward. No turn-list or downstream iOS coverage
  is claimed.

## 0.153.4 — 2026-09-07

- Schema provenance: official `@openai/codex@0.153.4` experimental export,
  byte-for-byte verified against the clean stable public `rust-v0.153.4`
  source bundle at peeled commit
  `3d2ee51ca2d5db578f328aa75e20aa22c0197c9a`.
- Contract: no public contract change from 0.153.3; all 416 schema files and
  generated request mappings are unchanged. Upstream updates Astra's bundled default and picker visibility and makes asynchronous-question guidance conditional on tool availability.
- Swift compatibility: updated version metadata; no compatibility fixes needed.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 15 `swift test` cases, `git diff --check`, and unchanged `Package.resolved`
  passed. Initialize, account, usage, and empty thread-list smoke calls passed
  against the exact official CLI using an isolated authenticated home, removed
  afterward. No turn-list or downstream iOS coverage is claimed.

## 0.153.3 — 2026-09-07

- Schema provenance: official `@openai/codex@0.153.3` experimental export,
  byte-for-byte verified against the clean stable public `rust-v0.153.3`
  source bundle at peeled commit
  `b1a547b1f73ce86205d9222ac19cff334b3b7a2e`.
- Contract: no public contract change from 0.153.2; all 416 schema files and
  generated request mappings are unchanged. Upstream adds GPT-6-Astra to Bedrock catalogs and corrects asynchronous-question guidance.
- Swift compatibility: updated version metadata; no compatibility fixes needed.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 15 `swift test` cases, `git diff --check`, and unchanged `Package.resolved`
  passed. Initialize, account, usage, and empty thread-list smoke calls passed
  against the exact official CLI using an isolated authenticated home, removed
  afterward. No turn-list or downstream iOS coverage is claimed.

## 0.153.2 — 2026-09-07

- Schema provenance: official `@openai/codex@0.153.2` experimental export,
  byte-for-byte verified against the clean stable public `rust-v0.153.2`
  source bundle at peeled commit
  `657a993cbee87acf52d14b758ce49dbd46d1b8eb`.
- Contract: no public contract change from 0.153.1; all 416 schema files and
  generated request mappings are unchanged. Upstream corrects the GPT-6-Astra Fast tier description; request execution is unchanged.
- Swift compatibility: updated version metadata; no compatibility fixes needed.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 15 `swift test` cases, `git diff --check`, and unchanged `Package.resolved`
  passed. Initialize, account, usage, and empty thread-list smoke calls passed
  against the exact official CLI using an isolated authenticated home, removed
  afterward. No turn-list or downstream iOS coverage is claimed.

## 0.153.1 — 2026-09-07

- Schema provenance: official `@openai/codex@0.153.1` experimental export,
  byte-for-byte verified against the clean stable public `rust-v0.153.1`
  source bundle at peeled commit
  `985641272869835d01d025ed2a218fbbce35fa9f`.
- Contract: no public contract change from 0.153.0; all 416 schema files and
  generated request mappings are unchanged. Upstream adds API configuration
  support for GPT-6-Astra without changing the default or picker visibility.
- Swift compatibility: updated version metadata; no compatibility fixes needed.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 15 `swift test` cases, `git diff --check`, and unchanged `Package.resolved`
  passed. Initialize, account, usage, and empty thread-list smoke calls passed
  against the exact official CLI using an isolated authenticated home, removed
  afterward. No turn-list or downstream iOS coverage is claimed.

## 0.153.0 — 2026-09-07

- Schema provenance: experimental export from official `@openai/codex@0.153.0`,
  verified byte-for-byte against all 416 files in the clean stable public tag
  `rust-v0.153.0` at peeled commit
  `41e22fee981a63b3698df7ed36bad393cda24715`. The tag's exporter
  uses this precomputed experimental bundle.
- Contract: adds `plugin/reconcile`, thread model and reasoning-effort
  metadata, asynchronous questions on agent messages, per-account app approval
  settings, raw-response usage metadata, and active-turn approval-reviewer
  updates. Two schema files were added and 28 existing files changed, with no
  removed files or RPCs. Existing fields retain their wire names and types.
- Swift compatibility: regenerated the request mapping and models and updated
  compatibility metadata. No generator or hand-written type repair was needed.
  Added a source-bundle export verifier and documented the equivalent export
  route and user-approved isolated release workflow.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 15 `swift test` cases, `git diff --check`, and unchanged `Package.resolved`
  passed. Basic smoke passed initialize, account, usage, and empty thread-list
  calls against the exact official CLI in an isolated authenticated home,
  removed afterward. No turn-list or downstream iOS coverage is claimed.

## 0.152.1 — 2026-09-07

- Schema provenance: experimental export from stable public Codex tag
  `rust-v0.152.1`, peeled commit
  `5adb68a49933ae446bf11935662c83dba55a0804`. Built the exact tag's CLI,
  restored Cargo's workspace-version-only lockfile normalization, and exported
  from the clean tag checkout with `--experimental`. The result also matches
  the official `@openai/codex@0.152.1` export byte-for-byte.
- Contract: no public contract change from 0.152.0; all 414 JSON Schema files
  are unchanged. Upstream fixes Guardian review of model-provided Node REPL
  policies; this does not change the exported app-server contract.
- Swift compatibility: updated compatibility metadata and default client
  version. No generator or hand-written compatibility fix was necessary.
- Verification: idempotent generation, `swift build --target AppServerClient`,
  all 15 `swift test` cases, `git diff --check`, and unchanged `Package.resolved`
  passed. The smoke CLI passed initialize, account, usage, and empty thread-list
  calls against official `@openai/codex@0.152.1` in an isolated authenticated
  home, which was removed afterward. No turn-list coverage is claimed.
- Release isolation: pending voice examples and stdio changes in the normal
  checkout were excluded; this release was prepared in a clean worktree.

## 0.152.0 — 2026-09-01

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.152.0`,
  peeled commit
  `316795b3cf2a45e90d121d9f46499d4658b2645c`.
- Contract: the export grows from 413 to 414 JSON Schema files, with 1
  addition, no removals, and 14 modified existing files. It adds authentication
  recovery started and completed notifications, the `openaiForm` MCP-server
  elicitation action, project sorting, expanded rate-limit metadata, and a
  shell-command `timeoutMs` field.
- Swift compatibility: added a hand-written elicitation-request override that
  keeps the `openai/form` and `openaiForm` wire modes as distinct Swift cases,
  with focused decoding and encoding coverage. Historical smoke-test guidance
  now prefers the exact official npm CLI in a fresh isolated authenticated
  Codex home and documents honest coverage limits for empty homes and older
  0.144.x servers.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 15 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.152.0` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.151.0 — 2026-08-29

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.151.0`,
  peeled commit
  `78c290807ce710180111df227df3b7a4fe845452`.
- Contract: the export grows from 411 to 413 JSON Schema files, with 2
  additions, no removals, and 31 modified existing files. It adds the
  `turn/settings/update` RPC, a `functionCallOutput` thread-item case, the
  `rateLimitExceeded` error code, and turn-scoped settings and usage metadata.
- Swift compatibility: updated both exhaustive thread-item switches in the
  smoke executable for the new `functionCallOutput` case.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 14 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.151.0` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.150.1 — 2026-08-27

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.150.1`,
  peeled commit
  `90854393966b21e9ebfd21b122334eb09a20c93d`.
- Contract: no public contract change from 0.150.0. Canonical comparison of all
  411 JSON Schema files found no additions, removals, or semantic changes.
- Swift compatibility: advanced package metadata, the default client version,
  and version-specific documentation to 0.150.1. No generator, override, or
  call-site fix was required.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 14 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.150.1` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.150.0 — 2026-08-26

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.150.0`,
  peeled commit
  `3b3b4f8fb3f6403e72c2d0533ed0d2f309c59717`.
- Contract: the export grows from 401 to 411 JSON Schema files, with 10
  additions, no removals, and 42 modified existing files. It adds MCP server
  event-stream start and stop RPCs, thread timeline listing, MCP event
  notifications, and realtime item-started, item-completed, and transcript
  delta notifications. Amazon Bedrock access-key login moves to dedicated
  union cases while the `accessKeys` Bedrock setup branch is removed.
  Collaboration and approval unions also gain new cases.
- Swift compatibility: no additional hand-written compatibility fix was
  required.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 14 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.150.0` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.149.1 — 2026-08-24

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.149.1`,
  peeled commit
  `ff29a44391deccde0aba0f8390337d7f3c319ea4`.
- Contract: no public contract change from 0.149.0. Canonical comparison of all
  401 JSON Schema files found no additions, removals, or semantic changes.
- Swift compatibility: advanced package metadata, the default client version,
  and version-specific documentation to 0.149.1. No generator, override, or
  call-site fix was required.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 14 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.149.1` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.149.0 — 2026-08-20

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.149.0`,
  peeled commit
  `758ef40f50c1a458425c7cfbf1eb12cbc07af0b0`.
- Contract: the export grows from 380 to 401 JSON Schema files, with 21
  additions, no removals, and 34 modified existing files. It adds Amazon
  Bedrock discovery and setup plus project create, delete, import, list, move,
  read, and update RPCs. It also adds project lifecycle and strict-review
  notifications. Threads gain required project assignment and filtering, and
  plan types gain `edu_plus` and `edu_pro`.
- Swift compatibility: added hand-written response overrides for
  `BedrockDiscoverResponse` and `BedrockSetupResponse`, with focused
  compile-time response-mapping coverage.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 14 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.149.0` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.148.0 — 2026-08-18

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.148.0`,
  peeled commit
  `3ba0f711642a888aec92a611a3f3b2211157ff89`.
- Contract: the export grows from 361 to 380 JSON Schema files, with 19
  additions, no removals, and 42 modified existing files. It adds server
  diagnostics, thread queue management, and thread revert RPCs, plus queue
  change and thread-reverted notifications. Existing account usage reads can
  now accept optional parameters. Discriminated unions gain packaged-default
  config layers, MCP-tool hook handlers, misalignment policy errors, and
  persistent MCP policy approval.
- Swift compatibility: updated the smoke client to pass an explicit empty
  optional params value to `account/usage/read`, matching its new typed
  optional params contract.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 14 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.148.0` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.147.0 — 2026-08-07

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.147.0`,
  peeled commit
  `be6e8eac029b183056b7e4402879f15d2c85f61b`.
- Contract: the export grows from 349 to 361 JSON Schema files, with 12
  additions, no removals, and 48 modified existing files. It adds plugin search
  and thread-section create, delete, list, move, and update RPCs. Thread
  sections replace the short-lived pinning fields and add section-position
  sorting. Tool user-input requests also gain a required `isBlocking` field.
- Swift compatibility: no additional hand-written compatibility fix was
  required.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 14 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.147.0` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.146.1 — 2026-08-05

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.146.1`,
  peeled commit
  `79b4f03d35962b005b007a015113b38930711665`.
- Contract: the export remains at 349 JSON Schema files, with no additions or
  removals and 3 modified files. The only semantic change is a nullable
  `modelSpecialty` field on `Model`, propagated through `ModelListResponse` and
  the aggregate schema bundles.
- Swift compatibility: no additional hand-written compatibility fix was
  required.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 14 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.146.1` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.146.0 — 2026-07-29

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.146.0`,
  peeled commit
  `e363b08c9175ac1cbe5893615dd2cb9ddf95043b`.
- Contract: the export grows from 347 to 349 JSON Schema files, with 2
  additions, no removals, and 44 modified existing files. It adds the
  `externalAgentConfig/import/recordHistory` RPC, thread pinning fields and
  filters, external-agent import attribution and detection bounds, and the
  `ent26` plan type.
- Swift compatibility: added an
  `ExternalAgentConfigImportHistoryRecordResponse` response override for the
  new RPC and extended the response-type compile check.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 14 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.146.0` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.145.0 — 2026-07-21

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.145.0`,
  peeled commit
  `25af12f7e61572b0bc18ddb1008be543b91519b0`.
- Contract: the export grows from 337 to 347 JSON Schema files, with 10
  additions, no removals, and 61 modified existing files. New RPCs cover
  installed-app reads, app metadata reads, environment status, and thread
  search occurrences; new notifications report environment connection state.
  The contract also adds audio input/output union cases and Amazon Bedrock
  login cases. Notably, the denied review decision changes from a string case
  to an object containing a rejection reason.
- Swift compatibility: added response overrides for `AppsReadResponse` and
  `AppsInstalledResponse` so the new request/response pairs generate and
  compile correctly.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 14 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. `swift run appserver-smoke`
  passed initialize, account, usage, and empty thread-list calls against the
  exact public `@openai/codex@0.145.0` CLI in an isolated authenticated Codex
  home; no turn-list coverage is claimed because that home had no threads.

## 0.144.6 — 2026-07-18

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.144.6`,
  peeled commit
  `5d1fbf26c43abc65a203928b2e31561cb039e06d`.
- Contract: no public contract change from 0.144.5. Canonical comparison of all
  337 JSON Schema files found no additions, removals, or semantic changes.
- Swift compatibility: advanced package metadata, the default client version,
  and version-specific documentation to 0.144.6. No generator, override, or
  call-site fixes were required.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 13 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. The exact public
  `@openai/codex@0.144.6` CLI identified itself as `codex-cli 0.144.6`, but the
  smoke gate stopped at `thread/list` with JSON-RPC `-32601` (`paginated_threads
  is not supported yet`); the basic gate therefore did not pass and no smoke
  call coverage is claimed.

## 0.144.5 — 2026-07-16

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.144.5`,
  peeled commit
  `87db9bc18ba5bc82c1cb4e4381b44f693ee35623`.
- Contract: no public contract change from 0.144.4. Canonical comparison of all
  337 JSON Schema files found no additions, removals, or semantic changes.
- Swift compatibility: advanced package metadata, the default client version,
  and version-specific documentation to 0.144.5. No generator, override, or
  call-site fixes were required.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 13 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. The exact public
  `@openai/codex@0.144.5` CLI identified itself as `codex-cli 0.144.5`, but the
  smoke gate stopped at `thread/list` with JSON-RPC `-32601` (`paginated_threads
  is not supported yet`); the basic gate therefore did not pass and no smoke
  call coverage is claimed.

## 0.144.4 — 2026-07-14

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.144.4`,
  peeled commit
  `8c68d4c87dc54d38861f5114e920c3de2efa5876`.
- Contract: no public contract change from 0.144.3. Canonical comparison of all
  337 JSON Schema files found no additions, removals, or semantic changes.
- Swift compatibility: advanced package metadata, the default client version,
  and version-specific documentation to 0.144.4. No generator, override, or
  call-site fixes were required.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 13 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. The exact public
  `@openai/codex@0.144.4` CLI identified itself as `codex-cli 0.144.4`, but the
  smoke gate stopped at `thread/list` with JSON-RPC `-32601` (`paginated_threads
  is not supported yet`); the basic gate therefore did not pass and no smoke
  call coverage is claimed.

## 0.144.3 — 2026-07-13

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.144.3`,
  peeled commit
  `78ad6e6bfd1d3b6a209acd3ef82172a96b25179c`.
- Contract: no public contract change from 0.144.2. Canonical comparison of all
  337 JSON Schema files found no additions, removals, or semantic changes.
- Swift compatibility: advanced package metadata, the default client version,
  and version-specific documentation to 0.144.3. No generator, override, or
  call-site fixes were required.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 13 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. The exact public
  `@openai/codex@0.144.3` CLI identified itself as `codex-cli 0.144.3`, but the
  smoke gate stopped at `thread/list` with JSON-RPC `-32601` (`paginated_threads
  is not supported yet`); the basic gate therefore did not pass and no smoke
  call coverage is claimed.

## 0.144.2 — 2026-07-13

- Schema provenance: regenerated and synchronized the exact experimental
  (`--experimental`) export from stable public Codex tag `rust-v0.144.2`,
  peeled commit
  `a6645b6b8a656360fa16fb7e1c6721d0697d3d6a`.
- Contract: no public contract change from 0.144.1. Canonical comparison of all
  337 JSON Schema files found no additions, removals, or semantic changes.
- Swift compatibility: advanced package metadata, the default client version,
  and version-specific documentation to 0.144.2. No generator, override, or
  call-site fixes were required. The README now identifies the stable public
  Codex tag as schema provenance and no longer attributes the schema to the
  downstream iOS branch.
- Verification: the generator was idempotent; `swift build --target
  AppServerClient`, all 13 `swift test` cases, `git diff --check`, and the
  `Package.resolved` unchanged check passed. The exact public
  `@openai/codex@0.144.2` CLI identified itself as `codex-cli 0.144.2`, but the
  smoke gate stopped at `thread/list` with JSON-RPC `-32601` (`paginated_threads
  is not supported yet`); the basic gate therefore did not pass and no smoke
  call coverage is claimed.
