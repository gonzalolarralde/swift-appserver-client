import Foundation
import Testing
@testable import AppServerClient

private func startupRoundTrip<T: Codable & Equatable>(_ type: T.Type, _ data: Data) throws -> T {
    let value = try JSONDecoder().decode(type, from: data)
    let encoded = try JSONEncoder().encode(value)
    #expect(try JSONSerialization.jsonObject(with: encoded) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
    #expect(try JSONDecoder().decode(type, from: encoded) == value)
    return value
}

@Test(arguments: [nil, false, true] as [Bool?])
func isolatedStartupRequestsPreserveExplicitInstructionsAndOptionalPolicy(_ flag: Bool?) throws {
    let request = AppServerModels.ClientRequest.ThreadStart.build(id: .integer(7), params: .init(
        baseInstructions: "Explicit base", developerInstructions: "Explicit developer",
        ephemeral: true, isolatedDynamicTools: flag))
    var params: [String: Any] = ["baseInstructions": "Explicit base",
        "developerInstructions": "Explicit developer", "ephemeral": true]
    params["isolatedDynamicTools"] = flag
    let data = try JSONSerialization.data(withJSONObject: ["id": 7, "method": "thread/start", "params": params])
    #expect(try startupRoundTrip(AppServerModels.ClientRequest.self, data) == request)
}

@Test(arguments: [nil, false, true] as [Bool?])
func isolatedStartupAcknowledgementsRemainOptionalForOlderServers(_ flag: Bool?) throws {
    let fixture = #"{"approvalPolicy":"never","approvalsReviewer":"user","cwd":"/workspace","model":"test","modelProvider":"openai","sandbox":{"type":"readOnly"},"thread":{"cliVersion":"test","createdAt":1,"cwd":"/workspace","ephemeral":true,"id":"thread","modelProvider":"openai","preview":"","projectId":"project","sessionId":"session","source":"appServer","status":{"type":"idle"},"turns":[],"updatedAt":2}}"#
    var wire = try #require(JSONSerialization.jsonObject(with: Data(fixture.utf8)) as? [String: Any])
    wire["isolatedDynamicTools"] = flag
    let value: AppServerModels.ClientRequest.ThreadStart.Response = try startupRoundTrip(
        Components.Schemas.ThreadStartResponse.self, JSONSerialization.data(withJSONObject: wire))
    #expect(value.isolatedDynamicTools == flag)
}

@Test func managedAnnouncementsPreserveOrderAndOptionalPresentationLabels() throws {
    let fixture = #"{"requirements":{"workspaceAnnouncements":[{"id":"second","message":"First shown","title":"Notice","buttonLabel":"Understood"},{"id":"first","message":"Second shown"}]}}"#
    let value = try startupRoundTrip(Components.Schemas.ConfigRequirementsReadResponse.self, Data(fixture.utf8))
    #expect(value.requirements?.workspaceAnnouncements == [
        .init(buttonLabel: "Understood", id: "second", message: "First shown", title: "Notice"),
        .init(id: "first", message: "Second shown"),
    ])
    for json in [#"{}"#, #"{"requirements":{}}"#, #"{"requirements":{"workspaceAnnouncements":null}}"#] {
        let older = try JSONDecoder().decode(Components.Schemas.ConfigRequirementsReadResponse.self, from: Data(json.utf8))
        #expect(older.requirements?.workspaceAnnouncements == nil)
    }
}
