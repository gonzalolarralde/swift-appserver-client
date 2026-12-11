import Foundation
import Testing
@testable import AppServerClient

@Test(arguments: [
    #"{"success":true,"contentItems":[{"type":"inputText","text":"Done"}]}"#,
    #"{"success":false,"contentItems":[]}"#,
    #"{"success":true,"structuredContent":{"items":[{"id":"🌿"}],"optional":null}}"#,
    #"{"success":true,"structuredContent":[]}"#,
    #"{"success":true,"structuredContent":null}"#,
    #"{"success":false,"structuredContent":false}"#,
    #"{"success":false,"errorMessage":"Unavailable"}"#,
])
func dynamicToolResultsPreserveExactlyOneRepresentation(_ json: String) throws {
    let data = Data(json.utf8)
    let expected = try #require(JSONSerialization.jsonObject(with: data) as? NSDictionary)
    var extended = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
    extended["_meta"] = ["client": "extension"]
    let result: AppServerModels.ServerRequest.ItemToolCall.Response =
        try JSONDecoder().decode(Components.Schemas.DynamicToolCallResult.self,
            from: JSONSerialization.data(withJSONObject: extended))
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(result)) as? NSDictionary == expected)
    #expect(try JSONDecoder().decode(Components.Schemas.DynamicToolCallResult.self, from: JSONEncoder().encode(result)) == result)
}

@Test(arguments: [
    #"{"success":true,"contentItems":[],"structuredContent":null}"#,
    #"{"success":true,"contentItems":[],"errorMessage":null}"#,
    #"{"success":false,"contentItems":null,"structuredContent":{}}"#,
    #"{"success":true}"#,
    #"{"success":true,"errorMessage":"Error"}"#,
    #"{"success":false,"errorMessage":null}"#,
    #"{"contentItems":[]}"#,
])
func dynamicToolResultsRejectAmbiguityAndInconsistentErrors(_ json: String) throws {
    #expect(throws: DecodingError.self) {
        try JSONDecoder().decode(Components.Schemas.DynamicToolCallResult.self, from: Data(json.utf8))
    }
}

@Test func historicalDynamicToolResponseInitializerRemainsAvailable() throws {
    let legacy = Components.Schemas.DynamicToolCallResponse(contentItems: [], success: true)
    let current = AppServerModels.ServerRequest.ItemToolCall.Response(contentItems: [], success: true)
    #expect(current == .contentItems(legacy))
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(current)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: JSONEncoder().encode(legacy)) as? NSDictionary)
}

@Test func dynamicToolCallsPreserveAdvertisedResultFormat() throws {
    let data = Data(#"{"threadId":"t","turnId":"u","callId":"c","tool":"lookup","arguments":{},"supportedResultFormat":"structuredContent"}"#.utf8)
    let value = try JSONDecoder().decode(Components.Schemas.DynamicToolCallParams.self, from: data)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
}

@Test func dynamicFunctionSpecsRetainStructuredOutputSchemas() throws {
    let data = Data(#"{"type":"function","name":"check","description":"Check","inputSchema":true,"outputSchema":{"type":"object","properties":{"ok":{"type":"boolean"}},"required":["ok"]}}"#.utf8)
    let standalone = try JSONDecoder().decode(Components.Schemas.DynamicToolSpec.self, from: data)
    let namespaced = try JSONDecoder().decode(Components.Schemas.DynamicToolNamespaceTool.self, from: data)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(standalone)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(namespaced)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
}
