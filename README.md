# Swift AppServer Client

Swift AppServer Client is a Swift package for talking to `codex app-server`.
It wraps the app-server JSON-RPC protocol with generated Swift models, typed
request/response mappings, and a simple stdio connection that launches
`codex app-server` as a child process.

The package currently focuses on model coverage and typed request plumbing. It
does not implement a high-level product API for every app-server feature yet.

## Package Contents

- `AppServerClient`: the library target.
- `appserver-smoke`: a small executable target that launches `codex app-server`,
  initializes the session, reads account information, and lists recent threads.
- `Scripts/generate-openapi.py`: regenerates the bundled OpenAPI document and
  Swift mapping helpers from the JSON schemas in `Sources/AppServerClient/JSONSchema`.

The generated Swift types come from `swift-openapi-generator`. A small set of
schema shapes that generate awkward Swift are overridden with hand-written
models under `Sources/AppServerClient/Models/TypeOverrides`.

## Compatibility

Release `0.180.0` is generated from the experimental app-server schema exposed
by the stable public Codex tag `rust-v0.180.0`. App-server experimental APIs can
change between Codex releases, so matching these versions is recommended.

### Deprecated compatibility APIs

The following compatibility additions are included starting in `0.160.1`;
the published `0.160.0` tag is unchanged.

Removed request and data-model symbols are retained instead of disappearing
from Swift source. `ThreadRollback` and its params/response types are
deprecated. Calling `send(request: ThreadRollback.self, with: ...)` throws
`AppServerClientError.unsupportedMethod("thread/rollback")` before allocating
a request ID or writing to the connection. The SDK does not substitute another
operation or restore server-side rollback support.

Historical plugin extension models, `PluginSummary.extensions`, and
`ConfigRequirements.windowsSandboxPrivateDesktop` remain Codable for older
stored responses. The removed fields are optional and are normally absent
from current responses; retaining them does not imply current server support.
Their generated structs and properties emit deprecation warnings.
`PluginEntrypoint` is documented as deprecated and uses deprecated payload
types; the current Swift OpenAPI generator does not emit availability
annotations for union enums themselves.

The generator applies `Scripts/openapi_codegen/legacy-schemas.json` as a
separate Swift compatibility overlay. The unmodified public-tag export in
`JSONSchema/` remains the source of truth for the current upstream contract.
An upstream symbol reintroduced in a future release takes precedence over
the historical overlay.

Starting in `0.161.0`, `CodexErrorInfo` retains its known `case1` through `case6`
Swift cases and nested payload names through a hand-written override. The new
`unknown` case preserves unrecognized server string/object errors losslessly.
Consumers with exhaustive switches must handle the new case. This does not
reinterpret an unknown server code as a known error or discard its details.

The removed `ModelProviderCapabilitiesReadResponse.namespaceTools` field is
retained as an optional deprecated property starting in `0.162.0`. It preserves
historical responses; absence does not imply a current namespace-tools policy.

Starting in `0.164.0`, image-generation items can return a durable `fileId`
instead of inline `result` data. Both fields are optional in Swift; consumers
must handle either representation. A hand-written model preserves common item
fields and both outputs when present, and rejects data with neither output.

Release `0.166.0` preserves item start/completion timestamps and image-generation
IDs. It also follows the upstream removal of `ReviewDelivery.detached`; use the
remaining inline review delivery mode.

The union-field generator fix also restores the already-required `serverName`
and `threadId`, plus optional `turnId`, on MCP elicitation payloads. Supply the
required context when constructing those payloads; earlier generated Swift
models incorrectly omitted these shared fields.

For `modelProvider/config/write`, use `.unchanged` to omit a setting,
`.clear` to send an explicit null, or `.set(value)` to replace it.

In `0.169.0`, function-call output audio also supports file references. Handle
the optional `audioUrl` and `fileId` fields. Gateway OAuth read/login accept
typed optional parameters for provider selection; calling either without
parameters still uses the server's default provider.

Release `0.171.0` adds streaming thread search and cancellation, realtime history
listing, default model-provider selection, and optional MCP registration
`environmentId` values. Realtime item switches must handle `frame`,
`turnInputAccepted`, and `sessionEndInputSaved`. The shared `observedAtMs` field
uses Unix milliseconds.

The upstream `currentTime/read` server request and `Project.position` field were
removed in `0.171.0`. Their Swift symbols remain deprecated for historical
messages, with `position` optional when decoding current projects.

In `0.172.0`, realtime history uses `sessionInputSaved` with a required `reason`
of `chunk` or `sessionEnd`. Handle this new Swift case; the deprecated
`sessionEndInputSaved` payload remains available for historical data. Bedrock
setup and login can select `amazon-bedrock-runtime` with optional `providerId`;
omitting it keeps the server's Mantle default. Model discovery reports Daybreak
availability and sampling can override the model. Spend-limit errors
distinguish API-key, project, and organization scopes.

Release `0.173.0` adds `fs/getMetadata.sizeBytes` as `UInt64?` and hook `onFailure`
policies. `ThreadGuardianReviewResponse.assessment` is now required; supply it
when constructing responses. The removed `Config.clientSearchProvider` field
and `WebSearchProvider` enum remain deprecated for historical configuration.
Gateway OAuth login accepts a config-server `target` only on the dedicated
`--startup-oauth` connection, mutually exclusive with `modelProvider`. The SDK
includes the startup handoff payload model; its normal stdio connection does
not orchestrate that separate startup flow.

In `0.180.0`, use `DynamicToolCallResult` to answer a dynamic tool call with
content items, structured JSON (including null), or an error message. Exactly one
representation is allowed, and errors encode `success: false`. The historical
`DynamicToolCallResponse` name aliases the content-items payload, and the result
type keeps its `init(contentItems:success:)` initializer. Use structured results
only when `supportedResultFormat` advertises them.

Select voices with `account/voiceSettings/read` and `account/voiceSettings/write`.
The old realtime-start `voice` property remains deprecated for historical data;
current servers use account voice settings. `thread/guardianReview` now requires
an explicit `toolCall` and can accept scoped `rootEvidence`. Image generation
retains arbitrary `imageMetadata`. MCP startup elapsed times use `UInt64?`.

Release `0.175.0` adds optional streaming for `thread/sample`. Set `stream` to
receive `thread/sample/textDelta` notifications correlated by the original
request ID; their text is provisional until the final RPC response. Notification
switches must handle the new `threadSampleTextDelta` case. Rate-limit reads can
select a loaded thread's provider with `threadId`. Spend snapshots can specify
`credit` or `usd` units and an `unlimited` cap; omitted units mean credits.
Managed requirements expose `allowLocal` (omission means true on older servers).
Environment lists no longer imply that the first selection is the default;
only a sole selection is the default. Release `0.176.0` restores manual approval
review by default; automatic review remains available via `approvals_reviewer`.
The exported reviewer's description still describes the prior eligible-session
default, so select the reviewer explicitly when its behavior matters.

Release `0.176.0` adds unique-directory creation, attaching a prepared environment
to an active turn on a stdio host, and paginated saved thread/turn metadata.
`ThreadTurnsListResponse.data` now contains `ThreadTurnsListTurn`, including an
optional metadata page, rather than `Turn`. Voice settings reads accept optional
`spokenLanguage`, and voice options report accents, descriptions, and preview
URLs. Function tools can advertise
an `outputSchema`; thread start/resume/fork can select MCP search routing.
MCP status gains the configured HTTP endpoint, managed requirements gain allowed
provider IDs, and turns can report their original `clientTurnId`. Plan enums add
financial-services, healthcare-consumption, and law values; update exhaustive
switches over `ClientRequest` and `PlanType` for the new cases.

Release `0.177.0` expands `ThreadTurnMetadataRecord` from a single search-record
structure to a union of steering inputs, inline-image references, attachments,
and web-search facts. Handle all four cases. The OpenTelemetry exporter adds
managed `gateway` routing. Its Swift representation keeps the historical
`case1`/`case2`/`case3` payloads and appends the new gateway as `case4`.

Release `0.178.0` adds `accountSession/add` for browser login to another
ChatGPT account, plus `thread/images/read` to resolve deferred history images.
History list/read responses now use `ThreadListEntry` and `ThreadListTurn`,
whose items are `ThreadListItem`: `value1` contains an ordinary `ThreadItem`,
while `value2` contains a user message or generated image with image references.
Set `deferImages` to opt into references; item reads can also defer selected
tool output. Historical `ThreadItemEntry` / `ThreadTurnsListTurn` names remain
deprecated for decoding older payloads, but current response arrays use the new
types. Cached history reuse requires matching, non-null `itemsRevision` values
and the ordering, completion, pagination, and output-option checks documented
on the generated response types.

Saved metadata adds agent activity, file edits, MCP resource/provider facts,
tool cards, and generated-image status; update exhaustive metadata switches.
Browser tab IDs use `UInt64`. Sites receipts expose flattened wire fields
through `receipt.publication`; `hasMcp` and `scheduleSuggestion` use
`SiteUpdate` (`unchanged`, `clear`, or `set`) to preserve sparse updates.
Workspace sessions can report access, deactivation, and FedRAMP compliance;
hooks can include workspace roots, and error codes add `gatewaySpendLimitExceeded`.

Release `0.179.0` adds experimental `isolatedDynamicTools` to `thread/start`.
Supply explicit `baseInstructions` and `developerInstructions`; the response
reports whether the host applied the isolated startup policy. Managed
requirements can include ordered `workspaceAnnouncements`, each with an `id`
and `message` plus optional `title` and `buttonLabel`. Missing or null lists
mean no announcements, and missing presentation labels use client defaults.
A sandbox retry can request a new approval for the same `itemId` with a distinct
`approvalId`; route and answer each callback independently.

In `0.180.0`, `thread/start` ignores `daybreakProgramPropagationEnrolled` and
uses the configured propagation setting. The field remains available on the
wire for older clients and servers.

`experimentalFeature/list` can filter by `names` before pagination. With
`compact: true`, `data` is empty. Read `states ?? []` in order and handle both
`.compact(name:stage:enabled:defaultEnabled:)` and `.full` records. The latter
preserve display text. Ordinary pages still use `data`.

Handle the new `.accountOrganizationMessagesDismiss` case in exhaustive
client request switches. When `account/workspaceMessages/read` returns
`gateway`, pass its `scopeId` and the selected `messageId` to
`account/organizationMessages/dismiss`. Dismissal is local to `CODEX_HOME`.
Agent messages may include a `fileEnvironment` describing the originating
machine. Paths and tool output classifications grant no access or authority.

## Requirements

Starting in `0.167.0`, audio user inputs and input-audio content can carry a
file ID instead of a URL. The corresponding `url` / `audioUrl` fields are
optional; handle `fileId` as well. Both representations retain their wire
discriminator, and encoding/decoding requires at least one representation.
This contract support does not imply audio support in every runtime or model.
Approval switches must handle `humanCommand`; only opt into
`requiredHumanApproval` when approvals are shown to a person and answered with
one-time decisions.

- Swift 6.2 or newer.
- Codex `0.180.0` must be available on `PATH` for the stdio connection and smoke
  executable.
- `codex app-server` must be supported by the installed Codex CLI.

## Building

```sh
swift build
```

To run the smoke executable:

```sh
swift run appserver-smoke
```

## Using From Another Swift Package

To depend on Swift AppServer Client from a SwiftPM package, add it to your
`Package.swift` dependencies:

```swift
dependencies: [
    .package(
        url: "https://github.com/gonzalolarralde/swift-appserver-client.git",
        branch: "main"
    ),
],
```

Then add the library product to the target that should use it:

```swift
targets: [
    .executableTarget(
        name: "MyTool",
        dependencies: [
            .product(
                name: "AppServerClient",
                package: "swift-appserver-client"
            ),
        ]
    ),
]
```

Prefer the matching tagged release:

```swift
dependencies: [
    .package(
        url: "https://github.com/gonzalolarralde/swift-appserver-client.git",
        exact: "0.180.0"
    ),
],
```

## Basic Usage

Create a stdio connection, start the event loop, send `initialize`, and then
send typed client requests:

```swift
import AppServerClient

@main
struct Main {
    static func main() async throws {
        let connection = try StdIOAppServerConnection.connect()
        let client = AppServerClient(connection: connection)

        Task {
            await client.handleEvents()
        }

        let initResult = try await client.sendInitialize()
        print("Codex home:", initResult.codexHome)

        let account = try await client.send(
            request: AppServerModels.ClientRequest.AccountRead.self,
            with: .init()
        )

        switch account.account {
        case let .chatgpt(chatGPT):
            print("Signed in as:", chatGPT.email ?? "email unavailable")
        case .apiKey:
            print("Using an API key account")
        case .amazonBedrock:
            print("Using Amazon Bedrock")
        case .none:
            print("No account detected")
        }
    }
}
```

`send(request:with:)` is generic over generated request types that conform to
`ClientRequestable`. The response type is inferred from the request mapping, so
this:

```swift
let threads = try await client.send(
    request: AppServerModels.ClientRequest.ThreadList.self,
    with: .init()
)
```

returns `AppServerModels.ClientRequest.ThreadList.Response`, which is currently
the generated `ThreadListResponse` model.

## Reading Threads

The smoke CLI shows the expected pattern for traversing thread data:

```swift
let threads = try await client.send(
    request: AppServerModels.ClientRequest.ThreadList.self,
    with: .init()
)

for thread in threads.data {
    print("Thread:", thread.name ?? "<Empty name>", thread.cwd)
}

if let firstThread = threads.data.first {
    let turns = try await client.send(
        request: AppServerModels.ClientRequest.ThreadTurnsList.self,
        with: .init(cursor: nil, itemsView: .full, threadId: firstThread.id)
    )

    for turn in turns.data {
        for item in turn.items {
            switch item {
            case let .agentMessage(message):
                print("Agent:", message.text)
            case let .userMessage(message):
                print("User:", message.content)
            case let .commandExecution(command):
                print("Command:", command.command)
            case let .mcpToolCall(toolCall):
                print("MCP tool:", toolCall.tool)
            default:
                print("Other item:", item)
            }
        }
    }
}
```

## Staging Attachments

The app-server accepts local image paths, while other local files are made
available to Codex through workspace paths. `AppServerFileUploader` copies a
selected file into an app-server-visible directory and reports waiting,
byte-progress, and completion states:

```swift
let uploader = AppServerFileUploader(
    destinationDirectory: workspace.appendingPathComponent("Attachments"),
    referenceRoot: workspace,
    maximumByteCount: 250 * 1024 * 1024
)

var uploaded: AppServerUploadedFile?
for try await state in uploader.uploadFile(at: selectedURL) {
    switch state {
    case .waiting:
        break
    case let .uploading(copied, total):
        print("Upload progress:", copied, "/", total)
    case let .completed(file):
        uploaded = file
    }
}
```

Build the corresponding `turn/start` input with
`AppServerTurnInputBuilder.make(text:attachments:)`. Images become typed
`localImage` inputs. Other files are listed by their workspace-relative paths
in the text input because the current app-server protocol has no general file
input variant.

## Event Handling

`AppServerClient.handleEvents()` reads messages from the app server. It resolves
pending client requests by JSON-RPC id, prints server requests and server
notifications, and falls back to pretty-printed JSON for messages that do not
decode into a known model.

For a real application, this is the likely place to replace the default
printing behavior with application-specific routing for:

- `AppServerModels.ServerRequest`
- `AppServerModels.ServerNotification`
- unknown JSON messages

## Regenerating OpenAPI and Mapping Code

The app-server protocol schemas are JSON Schema files. The Swift OpenAPI
generator is useful for models, but the package needs a reproducible OpenAPI
document and extra mapping glue for JSON-RPC requests and responses.

First generate the experimental schema from the matching Codex checkout:

```sh
cd /path/to/codex/codex-rs
cargo run -p codex-cli --bin codex -- \
  app-server generate-json-schema \
  --out /tmp/codex-app-server-schema \
  --experimental
```

Then replace the checked-in schema and regenerate the Swift inputs:

```sh
rsync -a --delete \
  /tmp/codex-app-server-schema/ \
  Sources/AppServerClient/JSONSchema/
python3 Scripts/generate-openapi.py
```

This updates:

- `Sources/AppServerClient/openapi.json`
- `Sources/AppServerClient/Models/DataModelMapping.swift`

Then build to let the Swift OpenAPI plugin regenerate its derived sources:

```sh
swift build --target AppServerClient
```

## Notes

- The transport is JSON-RPC over newline-delimited JSON on stdio.
- `StdIOAppServerConnection.connect()` launches `/usr/bin/env codex app-server`.
- The checked-in OpenAPI input is generated from `openapi.json.template` and the
  schema files. Edit the schema generation script instead of hand-editing
  generated output.
- Generated OpenAPI plugin output lives under `.build` and is not checked in.
- Requests whose protocol `params` are null support `send(request:)` without a
  `with:` argument.
- The generated `multiAgentMode` fields are retained for wire compatibility,
  but Codex `0.180.0` ignores them and derives proactive delegation from Ultra
  reasoning effort.
