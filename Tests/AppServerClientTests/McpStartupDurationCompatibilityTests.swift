import Foundation
import Testing
@testable import AppServerClient

@Test(arguments: [UInt64(0), UInt64(Int64.max) + 1, UInt64.max])
func mcpStartupDurationPreservesItsUnsignedWireRange(_ duration: UInt64) throws {
    let data = Data("{\"durationMs\":\(duration),\"environmentId\":\"env\",\"name\":\"checks\",\"status\":\"ready\",\"threadId\":\"thread\"}".utf8)
    let value = try JSONDecoder().decode(Components.Schemas.McpServerStatusUpdatedNotification.self, from: data)
    #expect(value == .init(durationMs: duration, environmentId: "env", name: "checks", status: .ready, threadId: "thread"))
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
}

@Test(arguments: ["", ",\"durationMs\":null"])
func mcpStartupDurationCanBeAbsent(_ duration: String) throws {
    let data = Data("{\"name\":\"checks\",\"status\":\"ready\"\(duration)}".utf8)
    #expect(try JSONDecoder().decode(Components.Schemas.McpServerStatusUpdatedNotification.self, from: data) ==
        .init(name: "checks", status: .ready))
}
