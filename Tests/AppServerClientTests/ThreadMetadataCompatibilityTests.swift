import Foundation
import Testing
@testable import AppServerClient

@Test func metadataRequestsAndNewHostRequestsUseTheExportedWireMethods() throws {
    let requests: [(AppServerModels.ClientRequest, String)] = [
        (AppServerModels.ClientRequest.ThreadMetadataList.build(id: .integer(1), params: .init(
            cursor: "page", limit: 128, threadId: "thread", turnId: "turn")),
         #"{"id":1,"method":"thread/metadata/list","params":{"cursor":"page","limit":128,"threadId":"thread","turnId":"turn"}}"#),
        (AppServerModels.ClientRequest.ThreadEnvironmentAttach.build(id: .integer(2), params: .init(
            cwd: "/workspace", environmentId: "env", threadId: "thread", turnId: "turn")),
         #"{"id":2,"method":"thread/environment/attach","params":{"cwd":"/workspace","environmentId":"env","threadId":"thread","turnId":"turn"}}"#),
        (AppServerModels.ClientRequest.FsCreateUniqueDirectory.build(id: .integer(3), params: .init(
            path: "/workspace/output", resolveSymlinksThrough: "/workspace", subdirectories: ["images"])),
         #"{"id":3,"method":"fs/createUniqueDirectory","params":{"path":"/workspace/output","resolveSymlinksThrough":"/workspace","subdirectories":["images"]}}"#),
    ]
    for (request, json) in requests {
        let data = Data(json.utf8)
        #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(request)) as? NSDictionary ==
            JSONSerialization.jsonObject(with: data) as? NSDictionary)
        #expect(try JSONDecoder().decode(AppServerModels.ClientRequest.self, from: data) == request)
    }
    let metadata: AppServerModels.ClientRequest.ThreadMetadataList.Response = .init(data: [], unavailableTurnIds: [])
    let attached: AppServerModels.ClientRequest.ThreadEnvironmentAttach.Response = .init()
    let directory: AppServerModels.ClientRequest.FsCreateUniqueDirectory.Response = .init(path: "/workspace/output-2", subdirectoriesCreated: false)
    #expect(try JSONDecoder().decode(Components.Schemas.ThreadMetadataListResponse.self, from: JSONEncoder().encode(metadata)) == metadata)
    #expect(try JSONDecoder().decode(Components.Schemas.ThreadEnvironmentAttachResponse.self, from: JSONEncoder().encode(attached)) == attached)
    #expect(try JSONDecoder().decode(Components.Schemas.FsCreateUniqueDirectoryResponse.self, from: JSONEncoder().encode(directory)) == directory)
}

@Test(arguments: [
    #"{"data":[{"firstSeenOrdinal":12,"record":{"type":"webSearch","links":[{"url":"https://example.test","title":"Example"}],"queries":["swift"],"query":"swift","viewedUrl":"https://example.test"},"sourceItemId":"item","turnId":"turn"}],"nextCursor":"next-page","unavailableTurnIds":["pending-turn"]}"#,
    #"{"data":[],"nextCursor":"more-pending","unavailableTurnIds":["pending-turn"]}"#,
])
func metadataPagesPreserveSearchFactsAndContinuationAcrossUnavailableTurns(_ json: String) throws {
    let data = Data(json.utf8)
    let value: AppServerModels.ClientRequest.ThreadMetadataList.Response =
        try JSONDecoder().decode(Components.Schemas.ThreadMetadataListResponse.self, from: data)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
    #expect(try JSONDecoder().decode(Components.Schemas.ThreadMetadataListResponse.self, from: JSONEncoder().encode(value)) == value)
}

@Test func turnListingPreservesTheNewTurnMetadataPageAndClientCorrelation() throws {
    let data = Data(#"{"data":[{"id":"turn","items":[],"status":"completed","clientTurnId":"caller-turn","metadata":{"data":[],"nextCursor":"facts-page"}}],"nextCursor":"turns-page"}"#.utf8)
    let value: AppServerModels.ClientRequest.ThreadTurnsList.Response =
        try JSONDecoder().decode(Components.Schemas.ThreadTurnsListResponse.self, from: data)
    let _: [Components.Schemas.ThreadTurnsListTurn] = value.data
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
    #expect(try JSONDecoder().decode(Components.Schemas.ThreadTurnsListResponse.self, from: JSONEncoder().encode(value)) == value)
}
