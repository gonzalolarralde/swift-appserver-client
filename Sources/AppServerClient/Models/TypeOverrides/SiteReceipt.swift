/// Sparse Sites updates distinguish omission (keep) from null (clear).
public enum SiteUpdate<Value: Codable & Hashable & Sendable>: Hashable, Sendable {
    case unchanged
    case clear
    case set(Value)
}

private extension KeyedDecodingContainer {
    func decodeSiteUpdate<Value>(_ type: Value.Type, forKey key: Key) throws -> SiteUpdate<Value> {
        guard contains(key) else { return .unchanged }
        if try decodeNil(forKey: key) { return .clear }
        return .set(try decode(type, forKey: key))
    }
}

private extension KeyedEncodingContainer {
    mutating func encodeSiteUpdate<Value>(_ update: SiteUpdate<Value>, forKey key: Key) throws {
        switch update {
        case .unchanged: break
        case .clear: try encodeNil(forKey: key)
        case .set(let value): try encode(value, forKey: key)
        }
    }
}

/// Sparse publication fields keep the upstream snake_case wire names.
public struct SitePublicationValue: Codable, Hashable, Sendable {
    public var projectId: String?
    public var id: String?
    public var versionId: String?
    public var _type: String?
    public var updatedAt: String?
    public var kind: String?
    public var status: String?
    public var slug: String?
    public var title: String?
    public var isCurrent: Bool?
    public var isAsyncPublication: Bool?
    public var hasMcp: SiteUpdate<Bool>
    public var currentLiveUrl: String?
    public var currentPreviewUrl: String?
    public var deploymentUrl: String?
    public var url: String?
    public var error: Bool?
    public var mcpConnection: Components.Schemas.SiteMcpConnection?

    public init(
        projectId: String? = nil,
        id: String? = nil,
        versionId: String? = nil,
        _type: String? = nil,
        updatedAt: String? = nil,
        kind: String? = nil,
        status: String? = nil,
        slug: String? = nil,
        title: String? = nil,
        isCurrent: Bool? = nil,
        isAsyncPublication: Bool? = nil,
        hasMcp: SiteUpdate<Bool> = .unchanged,
        currentLiveUrl: String? = nil,
        currentPreviewUrl: String? = nil,
        deploymentUrl: String? = nil,
        url: String? = nil,
        error: Bool? = nil,
        mcpConnection: Components.Schemas.SiteMcpConnection? = nil
    ) {
        self.projectId = projectId
        self.id = id
        self.versionId = versionId
        self._type = _type
        self.updatedAt = updatedAt
        self.kind = kind
        self.status = status
        self.slug = slug
        self.title = title
        self.isCurrent = isCurrent
        self.isAsyncPublication = isAsyncPublication
        self.hasMcp = hasMcp
        self.currentLiveUrl = currentLiveUrl
        self.currentPreviewUrl = currentPreviewUrl
        self.deploymentUrl = deploymentUrl
        self.url = url
        self.error = error
        self.mcpConnection = mcpConnection
    }

    private enum CodingKeys: String, CodingKey {
        case projectId = "project_id"
        case id
        case versionId = "version_id"
        case _type = "type"
        case updatedAt = "updated_at"
        case kind
        case status
        case slug
        case title
        case isCurrent = "is_current"
        case isAsyncPublication = "is_async_publication"
        case hasMcp = "has_mcp"
        case currentLiveUrl = "current_live_url"
        case currentPreviewUrl = "current_preview_url"
        case deploymentUrl = "deployment_url"
        case url
        case error
        case mcpConnection = "mcp_connection"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        projectId = try container.decodeIfPresent(String.self, forKey: .projectId)
        id = try container.decodeIfPresent(String.self, forKey: .id)
        versionId = try container.decodeIfPresent(String.self, forKey: .versionId)
        _type = try container.decodeIfPresent(String.self, forKey: ._type)
        updatedAt = try container.decodeIfPresent(String.self, forKey: .updatedAt)
        kind = try container.decodeIfPresent(String.self, forKey: .kind)
        status = try container.decodeIfPresent(String.self, forKey: .status)
        slug = try container.decodeIfPresent(String.self, forKey: .slug)
        title = try container.decodeIfPresent(String.self, forKey: .title)
        isCurrent = try container.decodeIfPresent(Bool.self, forKey: .isCurrent)
        isAsyncPublication = try container.decodeIfPresent(Bool.self, forKey: .isAsyncPublication)
        hasMcp = try container.decodeSiteUpdate(Bool.self, forKey: .hasMcp)
        currentLiveUrl = try container.decodeIfPresent(String.self, forKey: .currentLiveUrl)
        currentPreviewUrl = try container.decodeIfPresent(String.self, forKey: .currentPreviewUrl)
        deploymentUrl = try container.decodeIfPresent(String.self, forKey: .deploymentUrl)
        url = try container.decodeIfPresent(String.self, forKey: .url)
        error = try container.decodeIfPresent(Bool.self, forKey: .error)
        mcpConnection = try container.decodeIfPresent(Components.Schemas.SiteMcpConnection.self, forKey: .mcpConnection)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(projectId, forKey: .projectId)
        try container.encodeIfPresent(id, forKey: .id)
        try container.encodeIfPresent(versionId, forKey: .versionId)
        try container.encodeIfPresent(_type, forKey: ._type)
        try container.encodeIfPresent(updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(kind, forKey: .kind)
        try container.encodeIfPresent(status, forKey: .status)
        try container.encodeIfPresent(slug, forKey: .slug)
        try container.encodeIfPresent(title, forKey: .title)
        try container.encodeIfPresent(isCurrent, forKey: .isCurrent)
        try container.encodeIfPresent(isAsyncPublication, forKey: .isAsyncPublication)
        try container.encodeSiteUpdate(hasMcp, forKey: .hasMcp)
        try container.encodeIfPresent(currentLiveUrl, forKey: .currentLiveUrl)
        try container.encodeIfPresent(currentPreviewUrl, forKey: .currentPreviewUrl)
        try container.encodeIfPresent(deploymentUrl, forKey: .deploymentUrl)
        try container.encodeIfPresent(url, forKey: .url)
        try container.encodeIfPresent(error, forKey: .error)
        try container.encodeIfPresent(mcpConnection, forKey: .mcpConnection)
    }
}

/// Publication fields are flattened on the wire, alongside deployment and suggestion updates.
public struct SiteReceiptValue: Codable, Hashable, Sendable {
    public var publication: Components.Schemas.SitePublication
    public var deployment: Components.Schemas.SitePublication?
    public var scheduleSuggestion: SiteUpdate<Components.Schemas.SiteScheduleSuggestion>

    public init(
        publication: Components.Schemas.SitePublication = .init(),
        deployment: Components.Schemas.SitePublication? = nil,
        scheduleSuggestion: SiteUpdate<Components.Schemas.SiteScheduleSuggestion> = .unchanged
    ) {
        self.publication = publication
        self.deployment = deployment
        self.scheduleSuggestion = scheduleSuggestion
    }

    private enum CodingKeys: String, CodingKey {
        case deployment
        case scheduleSuggestion = "schedule_suggestion"
    }

    public init(from decoder: any Decoder) throws {
        publication = try .init(from: decoder)
        let container = try decoder.container(keyedBy: CodingKeys.self)
        deployment = try container.decodeIfPresent(Components.Schemas.SitePublication.self, forKey: .deployment)
        scheduleSuggestion = try container.decodeSiteUpdate(Components.Schemas.SiteScheduleSuggestion.self, forKey: .scheduleSuggestion)
    }

    public func encode(to encoder: any Encoder) throws {
        try publication.encode(to: encoder)
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(deployment, forKey: .deployment)
        try container.encodeSiteUpdate(scheduleSuggestion, forKey: .scheduleSuggestion)
    }
}
