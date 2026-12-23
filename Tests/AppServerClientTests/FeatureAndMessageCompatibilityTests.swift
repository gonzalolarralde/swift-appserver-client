import Foundation
import Testing
@testable import AppServerClient

private func checkWire<T: Codable & Equatable>(_ value: T, _ json: String) throws {
    let data = Data(json.utf8)
    #expect(try JSONDecoder().decode(T.self, from: data) == value)
    let encoded = try JSONEncoder().encode(value)
    #expect(try JSONSerialization.jsonObject(with: encoded) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
}

@Test func compactFeaturePagesPreserveRowOrderAndDisplayText() throws {
    typealias ListFeatures = AppServerModels.ClientRequest.ExperimentalFeatureList
    try checkWire(
        ListFeatures.build(id: .integer(2), params: .init(compact: true, names: ["beta", "core"])),
        #"{"id":2,"method":"experimentalFeature/list","params":{"compact":true,"names":["beta","core"]}}"#
    )
    let full = Components.Schemas.ExperimentalFeature(
        defaultEnabled: true, displayName: "Preview", enabled: false, name: "beta", stage: .beta
    )
    let mixed = ListFeatures.Response(data: [], nextCursor: "more", states: [
        .compact(name: "core", stage: .stable, enabled: true, defaultEnabled: false),
        .full(full),
    ])
    try checkWire(mixed, #"""
        {"data":[],"nextCursor":"more","states":[
            ["core","stable",true,false],
            {"name":"beta","stage":"beta","enabled":false,"defaultEnabled":true,"displayName":"Preview"}
        ]}
        """#)
    try checkWire(ListFeatures.Response(data: []), #"{"data":[]}"#)
}

@Test(arguments: [
    #"["core","stable",true]"#,
    #"["core","stable",true,false,false]"#,
    #"["core",true,"stable",false]"#,
    #"["core","stable",true,1]"#,
    #"["core","unrecognized",false,true]"#,
])
func malformedCompactFeaturesFailDecoding(_ json: String) {
    #expect(throws: DecodingError.self) {
        try JSONDecoder().decode(Components.Schemas.ExperimentalFeatureState.self, from: Data(json.utf8))
    }
}

@Test func workspaceDismissalUsesScopedIDsAndItsOwnResponse() throws {
    typealias Dismiss = AppServerModels.ClientRequest.AccountOrganizationMessagesDismiss
    try checkWire(
        Dismiss.build(id: .integer(3), params: .init(messageId: "notice", scopeId: "scope")),
        #"{"id":3,"method":"account/organizationMessages/dismiss","params":{"messageId":"notice","scopeId":"scope"}}"#
    )
    let response: Dismiss.Response = try JSONDecoder().decode(
        Components.Schemas.DismissOrganizationMessageResponse.self, from: Data("{}".utf8)
    )
    try checkWire(response, "{}")
    typealias Messages = AppServerModels.ClientRequest.AccountWorkspaceMessagesRead.Response
    try checkWire(Messages(featureEnabled: true, messages: []), #"{"featureEnabled":true,"messages":[]}"#)
    try checkWire(
        Messages(featureEnabled: true, gateway: .init(dismissedMessageId: "notice", scopeId: "scope"), messages: []),
        #"{"featureEnabled":true,"gateway":{"dismissedMessageId":"notice","scopeId":"scope"},"messages":[]}"#
    )
}

@Test func historyPreservesFileOriginsAndToolOutputClassification() throws {
    typealias Item = Components.Schemas.ThreadItem
    let origin = Components.Schemas.MessageFileEnvironment(environmentId: "remote", workspaceRoots: ["/repo"])
    try checkWire(
        Item.agentMessage(.init(fileEnvironment: origin, id: "a", text: "See notes", _type: .agentMessage)),
        #"{"type":"agentMessage","id":"a","text":"See notes","fileEnvironment":{"environmentId":"remote","workspaceRoots":["/repo"]}}"#
    )
    try checkWire(
        Item.functionCallOutput(.init(id: "b", isSteer: true, kind: .delegation, name: "agent",
            output: .text("Continue"), _type: .functionCallOutput)),
        #"{"type":"functionCallOutput","id":"b","isSteer":true,"kind":"delegation","name":"agent","output":"Continue"}"#
    )
    try checkWire(
        Components.Schemas.TurnToolOutput(kind: .automation, name: "job", output: .text("Run")),
        #"{"kind":"automation","name":"job","output":"Run"}"#
    )
}
