import Foundation
import Testing
@testable import AppServerClient

@Test(arguments: [UInt64(0), UInt64(Int64.max) + 1, UInt64.max])
func fileMetadataPreservesUnsignedSizes(_ size: UInt64) throws {
    let data = Data("{\"createdAtMs\":1,\"isDirectory\":false,\"isFile\":true,\"isSymlink\":false,\"modifiedAtMs\":2,\"sizeBytes\":\(size)}".utf8)
    let decoded: AppServerModels.ClientRequest.FsGetMetadata.Response =
        try JSONDecoder().decode(Components.Schemas.FsGetMetadataResponse.self, from: data)
    #expect(decoded == .init(createdAtMs: 1, isDirectory: false, isFile: true, isSymlink: false, modifiedAtMs: 2, sizeBytes: size))
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(decoded)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
}

@Test(arguments: ["", ",\"sizeBytes\":null"])
func fileMetadataAcceptsOlderAndNonFileResponses(_ size: String) throws {
    let data = Data("{\"createdAtMs\":1,\"isDirectory\":true,\"isFile\":false,\"isSymlink\":false,\"modifiedAtMs\":2\(size)}".utf8)
    let decoded = try JSONDecoder().decode(Components.Schemas.FsGetMetadataResponse.self, from: data)
    #expect(decoded == .init(createdAtMs: 1, isDirectory: true, isFile: false, isSymlink: false, modifiedAtMs: 2))
}

@Test func fileMetadataRejectsNegativeSizes() throws {
    let data = Data(#"{"createdAtMs":1,"isDirectory":false,"isFile":true,"isSymlink":false,"modifiedAtMs":2,"sizeBytes":-1}"#.utf8)
    #expect(throws: DecodingError.self) {
        try JSONDecoder().decode(Components.Schemas.FsGetMetadataResponse.self, from: data)
    }
}
