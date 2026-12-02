/// File metadata with the full unsigned 64-bit size range from the wire contract.
public struct FsGetMetadataResponseValue: Codable, Hashable, Sendable {
    public var createdAtMs: Int64
    public var isDirectory: Bool
    public var isFile: Bool
    public var isSymlink: Bool
    public var modifiedAtMs: Int64
    /// Nil for non-files and for responses from servers that omit file sizes.
    public var sizeBytes: UInt64?

    public init(
        createdAtMs: Int64,
        isDirectory: Bool,
        isFile: Bool,
        isSymlink: Bool,
        modifiedAtMs: Int64,
        sizeBytes: UInt64? = nil
    ) {
        self.createdAtMs = createdAtMs
        self.isDirectory = isDirectory
        self.isFile = isFile
        self.isSymlink = isSymlink
        self.modifiedAtMs = modifiedAtMs
        self.sizeBytes = sizeBytes
    }

    public enum CodingKeys: String, CodingKey {
        case createdAtMs
        case isDirectory
        case isFile
        case isSymlink
        case modifiedAtMs
        case sizeBytes
    }
}
