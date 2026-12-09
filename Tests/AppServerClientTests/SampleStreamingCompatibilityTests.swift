import Foundation
import Testing
@testable import AppServerClient

@Test(arguments: [true, false, nil] as [Bool?])
func samplingPreservesStreamingChoiceAndHistoricalOmission(_ stream: Bool?) throws {
    let params: AppServerModels.ClientRequest.ThreadSample.Params = .init(
        expectedTurnId: "turn-1", prompt: "Summarize", stream: stream, threadId: "thread-1")
    let encoded = try JSONEncoder().encode(params)
    var expected: [String: Any] = ["expectedTurnId": "turn-1", "prompt": "Summarize", "threadId": "thread-1"]
    if let stream { expected["stream"] = stream }
    #expect(try JSONSerialization.jsonObject(with: encoded) as? NSDictionary == expected as NSDictionary)
    #expect(try JSONDecoder().decode(Components.Schemas.ThreadSampleParams.self, from: encoded) == params)
}

@Test(arguments: [
    (#""sample-1""#, RequestIdValue.string("sample-1")),
    ("-9223372036854775808", RequestIdValue.integer(.min)),
    ("9223372036854775807", RequestIdValue.integer(.max)),
])
func provisionalSampleTextRetainsItsRequestCorrelation(_ jsonID: String, _ requestID: RequestIdValue) throws {
    let data = Data("{\"method\":\"thread/sample/textDelta\",\"params\":{\"delta\":\"Partial text\",\"requestId\":\(jsonID)}}".utf8)
    let value = try JSONDecoder().decode(AppServerModels.ServerNotification.self, from: data)
    let expected = AppServerModels.ServerNotification.ThreadSampleTextDelta.build(
        params: .init(delta: "Partial text", requestId: requestID))
    #expect(value == expected)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
}
