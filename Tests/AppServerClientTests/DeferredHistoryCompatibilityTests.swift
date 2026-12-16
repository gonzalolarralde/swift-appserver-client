import Foundation
import Testing
@testable import AppServerClient

private func historyRoundTrip<T: Codable & Equatable>(_ type: T.Type, _ json: String) throws -> T {
    let data = Data(json.utf8)
    let value = try JSONDecoder().decode(type, from: data)
    let encoded = try JSONEncoder().encode(value)
    #expect(try JSONSerialization.jsonObject(with: encoded, options: .fragmentsAllowed) as? NSObject ==
        JSONSerialization.jsonObject(with: data, options: .fragmentsAllowed) as? NSObject)
    #expect(try JSONDecoder().decode(type, from: encoded) == value)
    return value
}

@Test func accountAddAndDeferredImageRequestsUseTheirExactMethodsAndResponseTypes() throws {
    let requests: [(AppServerModels.ClientRequest, String)] = [
        (AppServerModels.ClientRequest.AccountSessionAdd.build(id: .integer(1), params: .init(switchToAddedAccount: true)),
         #"{"id":1,"method":"accountSession/add","params":{"switchToAddedAccount":true}}"#),
        (AppServerModels.ClientRequest.ThreadImagesRead.build(id: .integer(2), params: .init(
            index: 4294967295, itemId: "image", sourceKey: "message:0", threadId: "thread", turnId: "turn")),
         #"{"id":2,"method":"thread/images/read","params":{"index":4294967295,"itemId":"image","sourceKey":"message:0","threadId":"thread","turnId":"turn"}}"#),
        (AppServerModels.ClientRequest.ThreadItemsRead.build(id: .integer(3), params: .init(
            deferImages: true, deferOutput: .init(commandExecution: true, mcpToolCall: false),
            itemIds: ["image"], threadId: "thread", turnId: "turn")),
         #"{"id":3,"method":"thread/items/read","params":{"deferImages":true,"deferOutput":{"commandExecution":true,"mcpToolCall":false},"itemIds":["image"],"threadId":"thread","turnId":"turn"}}"#),
    ]
    for (request, json) in requests {
        #expect(try historyRoundTrip(AppServerModels.ClientRequest.self, json) == request)
    }
    let added: AppServerModels.ClientRequest.AccountSessionAdd.Response =
        try historyRoundTrip(Components.Schemas.AccountSessionsAddResponse.self, #"{"authUrl":"https://example.test/login","loginId":"login"}"#)
    #expect(added == .init(authUrl: "https://example.test/login", loginId: "login"))
    for json in [#"{"url":"data:image/png;base64,AA=="}"#, #"{"result":"AA=="}"#] {
        let _: AppServerModels.ClientRequest.ThreadImagesRead.Response =
            try historyRoundTrip(Components.Schemas.ThreadImageReadResponse.self, json)
    }
}

@Test(arguments: [
    #"{"id":"agent","type":"agentMessage","text":"hello","startedAtMs":1700000000123,"completedAtMs":1700000000456}"#,
    #"{"id":"ordinary","type":"userMessage","content":[{"type":"text","text":"hello","text_elements":[]}],"startedAtMs":1700000000123}"#,
    #"{"id":"mixed","type":"userMessage","clientId":"client","content":[{"type":"text","text":"look","text_elements":[]},{"type":"image","detail":"high","imageRef":{"turnId":"turn","itemId":"mixed","index":1,"width":4294967295,"height":2,"sourceKey":"client:0"}}],"startedAtMs":1700000000123,"completedAtMs":1700000000456}"#,
    #"{"id":"generated","type":"imageGeneration","status":"completed","imageRef":{"turnId":"turn","itemId":"generated","index":0},"generationId":"generation","imageMetadata":{"format":"png"},"inputImages":[],"savedPath":"/tmp/image.png","transparentBackground":false,"revisedPrompt":"draw","startedAtMs":1700000000123,"completedAtMs":1700000000456}"#,
    #"{"id":"inline","type":"imageGeneration","status":"completed","result":"AA==","startedAtMs":1700000000123}"#,
])
func historyItemsPreserveOrdinaryAndDeferredImagesAndFlatTimestamps(_ json: String) throws {
    let item = try historyRoundTrip(Components.Schemas.ThreadListItem.self, json)
    let pageJSON = #"{"data":[{"id":"turn","items":["# + json +
        #"],"status":"completed","metadata":{"data":[]}}],"itemsRevision":"revision","nextCursor":"next"}"#
    let page = try historyRoundTrip(Components.Schemas.ThreadTurnsListResponse.self, pageJSON)
    #expect(page.data.first?.items == [item])
    #expect(page.itemsRevision == "revision")
    let entriesJSON = #"{"data":[{"item":"# + json + #","turnId":"turn","outputDeferred":true,"startedAtMs":1700000000123}]}"#
    let entries = try historyRoundTrip(Components.Schemas.ThreadItemsReadResponse.self, entriesJSON)
    #expect(entries.data.first?.item == item)
}

@Test func historicalHistoryNamesRemainAvailableForOldPayloads() throws {
    let item = try historyRoundTrip(Components.Schemas.ThreadItemEntry.self,
        #"{"item":{"type":"agentMessage","id":"message","text":"old"},"turnId":"turn"}"#)
    let turn = try historyRoundTrip(Components.Schemas.ThreadTurnsListTurn.self,
        #"{"id":"turn","items":[{"type":"agentMessage","id":"message","text":"old"}],"status":"completed"}"#)
    #expect(turn.items == [item.item])
}

@Test(arguments: [UInt64(0), UInt64(Int64.max) + 1, UInt64.max])
func browserTabIDsRetainTheFullUnsignedRange(_ id: UInt64) throws {
    let tab = try historyRoundTrip(Components.Schemas.BrowserTab.self,
        "{\"id\":\(id),\"title\":\"Tab\",\"url\":\"https://example.test\",\"faviconUrl\":\"https://example.test/icon\"}")
    #expect(tab == .init(faviconUrl: "https://example.test/icon", id: id, title: "Tab", url: "https://example.test"))
}

@Test(arguments: [#"{"id":-1}"#, #"{"id":18446744073709551616}"#])
func browserTabIDsRejectValuesOutsideTheWireRange(_ json: String) {
    #expect(throws: (any Error).self) {
        try JSONDecoder().decode(Components.Schemas.BrowserTab.self, from: Data(json.utf8))
    }
}

@Test(arguments: [
    #"{}"#,
    #"{"has_mcp":null,"schedule_suggestion":null}"#,
    #"{"has_mcp":false,"schedule_suggestion":{"title":"Daily","schedule":"daily"}}"#,
    #"{"project_id":"project","id":"receipt","version_id":"version","type":"site","updated_at":"today","kind":"preview","status":"ready","slug":"demo","title":"Demo","is_current":true,"is_async_publication":false,"has_mcp":true,"current_live_url":"https://live.test","current_preview_url":"https://preview.test","deployment_url":"https://deployment.test","url":"https://site.test","error":false,"mcp_connection":{},"deployment":{"project_id":"project","has_mcp":null,"mcp_connection":{}},"schedule_suggestion":null}"#,
])
func siteReceiptsPreserveSnakeCaseAndSparseKeepClearSetUpdates(_ json: String) throws {
    let receipt = try historyRoundTrip(Components.Schemas.SiteReceipt.self, json)
    let wire = try #require(JSONSerialization.jsonObject(with: Data(json.utf8)) as? NSDictionary)
    if wire["schedule_suggestion"] is NSNull {
        #expect(receipt.scheduleSuggestion == .clear)
    } else if wire["schedule_suggestion"] == nil {
        #expect(receipt.scheduleSuggestion == .unchanged)
    } else {
        #expect(receipt.scheduleSuggestion == .set(.init(schedule: "daily", title: "Daily")))
    }
    if wire["has_mcp"] is NSNull {
        #expect(receipt.publication.hasMcp == .clear)
    } else if let value = wire["has_mcp"] as? Bool {
        #expect(receipt.publication.hasMcp == .set(value))
    } else {
        #expect(receipt.publication.hasMcp == .unchanged)
    }
}

@Test(arguments: [
    #"{"sessions":[]}"#,
    #"{"activeSessionId":"session","sessions":[{"sessionId":"session","isActive":true,"lastUsedAt":42,"workspaces":[{"accountId":"workspace","canAccessWithSession":false,"isDeactivated":true,"isFedrampCompliantWorkspace":true}]}],"supportsChatgptAccountSwitching":true}"#,
])
func accountSessionsPreserveAccessFlagsAndOlderServerOmissions(_ json: String) throws {
    _ = try historyRoundTrip(Components.Schemas.AccountSessionsResponse.self, json)
    _ = try historyRoundTrip(Components.Schemas.AccountSessionsSwitchResponse.self, json)
}

@Test(arguments: [
    #"{"type":"command","async":false,"command":"echo roots","includeWorkspaceRoots":true}"#,
    #"{"type":"mcp_tool","server":"hooks","tool":"inspect","input":{},"includeWorkspaceRoots":false}"#,
])
func configuredHooksPreserveOptInWorkspaceRoots(_ json: String) throws {
    _ = try historyRoundTrip(Components.Schemas.ConfiguredHookHandler.self, json)
}

@Test func gatewaySpendLimitUsesTheKnownErrorCase() throws {
    #expect(try historyRoundTrip(Components.Schemas.CodexErrorInfo.self, #""gatewaySpendLimitExceeded""#) ==
        .case1(.gatewaySpendLimitExceeded))
}

@Test(arguments: [
    #"{"type":"fileEdits","cwd":"/workspace","files":[{"path":"src/Old.swift","renamedTo":"src/New.swift","added":4294967295,"removed":2},{"path":"README.md"}]}"#,
    #"{"type":"agent","activity":{"type":"lifecycle","agentPath":"/root/research","agentThreadId":"agent","kind":"completed","model":"test"}}"#,
    #"{"type":"agent","activity":{"type":"collaboration","senderThreadId":"sender","status":"completed","tool":"sendMessage","assignmentPreview":"Review changes","assignmentPreviewDeferred":true,"model":"test"}}"#,
    #"{"type":"agent","activity":{"type":"participant","threadId":"participant","receiverIndex":4294967295,"status":"running"}}"#,
    #"{"type":"mcpToolCall","server":"resources","tool":"search","hasExplicitResourceActivities":true,"requiresFullItem":true,"pluginId":"plugin","resourceUri":"ui://search","resources":[{"activities":["read","created","updated"],"id":"resource","url":"https://example.test","title":"Example","mimeType":"text/plain"}],"providers":[{"id":"provider","title":"Provider","accessMode":"connected","delayMinutes":4294967295,"icons":[{"src":"https://example.test/icon","theme":"dark"}]}],"card":{"type":"page","activity":"created","pageId":"page","title":"Page"}}"#,
    #"{"type":"mcpToolCall","server":"resources","tool":"search","hasExplicitResourceActivities":true,"resources":[],"providers":[]}"#,
    #"{"type":"mcpToolCall","server":"resources","tool":"search","hasExplicitResourceActivities":false,"resources":[]}"#,
    #"{"type":"generatedImage","status":"completed","fileId":"file","savedPath":"/tmp/image.png","hasPanoramaPrompt":true,"transparentBackground":false}"#,
    #"{"type":"command"}"#,
    #"{"type":"reasoning"}"#,
    #"{"type":"commentary"}"#,
    #"{"type":"toolCard","card":{"type":"page","activity":"updated","pageId":"page","title":"Page"}}"#,
    #"{"type":"toolCard","card":{"type":"drive","urls":["https://drive.test"],"mimeType":"text/plain","title":"Drive"}}"#,
    #"{"type":"toolCard","card":{"type":"siteSchedule","automation":{"id":"schedule","is_enabled":true,"title":"Daily","schedule":"daily","display_schedule":"Every day","next_run_times":["tomorrow"]}}}"#,
    #"{"type":"toolCard","card":{"type":"site","projectId":"fallback","receipt":{"project_id":"project","has_mcp":null,"schedule_suggestion":null,"deployment":{"has_mcp":false}}}}"#,
    #"{"type":"toolCard","card":{"type":"browserTool","computerUseChrome":true,"pageUrl":"https://example.test","title":"Browser","surface":{"kind":"browserUse","backend":"chrome","browserFamily":"chromium","browserId":"browser","extensionInstanceId":"extension","history":{"browser_id":"browser","provider":"chrome"},"openTabs":[{"id":18446744073709551615,"title":"Tab","url":"https://example.test","faviconUrl":"https://example.test/icon"}],"sessionEnded":false,"webMcpCalls":[{"kind":"invokeTool","name":"click","hasDetails":true,"sourceHostname":"example.test","title":"Click"}]}}}"#,
    #"{"type":"toolCard","card":{"type":"browserTool","computerUseChrome":false,"surface":{"kind":"computerUse","app":{"kind":"appId","appId":"com.example.App"}}}}"#,
    #"{"type":"toolCard","card":{"type":"browserTool","computerUseChrome":false,"surface":{"kind":"computerUse","app":{"kind":"displayName","displayName":"App"}}}}"#,
    #"{"type":"toolCard","card":{"type":"environmentReview"}}"#,
    #"{"type":"toolCard","card":{"type":"createdTask","kind":"cron","clientThreadId":"client","hostId":"host","target":"target","threadId":"thread"}}"#,
    #"{"type":"toolCard","card":{"type":"automationView","automationId":"automation"}}"#,
    #"{"type":"toolCard","card":{"type":"automationDelete","automationId":"automation","status":"not_found","snapshot":{"kind":"heartbeat","name":"Daily","rrule":"daily"}}}"#,
    #"{"type":"toolCard","card":{"type":"environmentSetup","access":"private","name":"Development","networkEnabled":true,"networkDomains":[],"repositories":["repo"],"secretNames":["TOKEN"],"success":true}}"#,
    #"{"type":"toolCard","card":{"type":"environmentSetup","access":"private","name":"Development","networkEnabled":false,"repositories":[],"secretNames":[],"success":false}}"#,
])
func savedMetadataPreservesAgentFileResourceAndToolCardDetails(_ json: String) throws {
    _ = try historyRoundTrip(Components.Schemas.ThreadTurnMetadataRecord.self, json)
}
