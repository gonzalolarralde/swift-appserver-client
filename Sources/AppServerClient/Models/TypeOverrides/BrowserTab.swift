/// Browser identifiers span the full unsigned 64-bit range.
public struct BrowserTabValue: Codable, Hashable, Sendable {
    public var faviconUrl: String?
    public var id: UInt64
    public var title: String?
    public var url: String?

    public init(faviconUrl: String? = nil, id: UInt64, title: String? = nil, url: String? = nil) {
        self.faviconUrl = faviconUrl
        self.id = id
        self.title = title
        self.url = url
    }
}
