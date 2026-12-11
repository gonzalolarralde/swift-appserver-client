import Foundation
import Testing
@testable import AppServerClient

@Test(arguments: [
    #"{"type":"steer","contentIndex":4294967295,"clientId":"caller","input":{"type":"text","text":"Continue","text_elements":[]}}"#,
    #"{"type":"steerInlineImage","contentIndex":0,"clientId":"caller"}"#,
    #"{"type":"attachment","path":"C:\\artifacts\\image.png"}"#,
    #"{"type":"webSearch","links":[],"queries":[]}"#,
])
func extendedMetadataPreservesSteeringReferencesAttachmentsAndSearch(_ json: String) throws {
    let data = Data(json.utf8)
    let value = try JSONDecoder().decode(Components.Schemas.ThreadTurnMetadataRecord.self, from: data)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
    #expect(try JSONDecoder().decode(Components.Schemas.ThreadTurnMetadataRecord.self, from: JSONEncoder().encode(value)) == value)
}

@Test func gatewayExporterPreservesHistoricalSwiftConstructorsAndWireFormats() throws {
    let values: [(Components.Schemas.OtelExporter, String)] = [
        (.case1(.none), #""none""#),
        (.case2(.init(otlpHttp: .init(endpoint: "https://example.test/otel", headers: .init(), _protocol: .binary))),
         #"{"otlp-http":{"endpoint":"https://example.test/otel","headers":{},"protocol":"binary"}}"#),
        (.case3(.init(otlpGrpc: .init(endpoint: "https://example.test/otel", headers: .init()))),
         #"{"otlp-grpc":{"endpoint":"https://example.test/otel","headers":{}}}"#),
        (.case4(.gateway), #""gateway""#),
    ]
    for (value, json) in values {
        let data = Data(json.utf8)
        #expect(try JSONDecoder().decode(Components.Schemas.OtelExporter.self, from: data) == value)
        #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value), options: .fragmentsAllowed) as? NSObject ==
            JSONSerialization.jsonObject(with: data, options: .fragmentsAllowed) as? NSObject)
    }
}
