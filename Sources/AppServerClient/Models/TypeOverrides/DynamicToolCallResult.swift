import OpenAPIRuntime

/// A tool reply carries exactly one result representation, including JSON null.
public enum DynamicToolCallResultValue: Codable, Hashable, Sendable {
    case contentItems(Components.Schemas.DynamicToolCallContentItems)
    case structuredContent(OpenAPIValueContainer, success: Bool)
    case errorMessage(String)

    /// Preserves the historical content-items response initializer.
    public init(contentItems: [Components.Schemas.DynamicToolCallOutputContentItem], success: Bool) {
        self = .contentItems(.init(contentItems: contentItems, success: success))
    }

    public enum CodingKeys: String, CodingKey {
        case contentItems, structuredContent, errorMessage, success
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let success = try container.decode(Bool.self, forKey: .success)
        let fields: [CodingKeys] = [.contentItems, .structuredContent, .errorMessage]
        let present = fields.filter { container.contains($0) }
        guard present.count == 1, let field = present.first else {
            throw DecodingError.dataCorrupted(.init(
                codingPath: decoder.codingPath,
                debugDescription: "Expected exactly one tool result representation"
            ))
        }
        switch field {
        case .contentItems:
            self = .contentItems(.init(
                contentItems: try container.decode([Components.Schemas.DynamicToolCallOutputContentItem].self, forKey: .contentItems),
                success: success
            ))
        case .structuredContent:
            self = .structuredContent(try container.decode(OpenAPIValueContainer.self, forKey: .structuredContent), success: success)
        case .errorMessage:
            guard !success else {
                throw DecodingError.dataCorruptedError(forKey: .success, in: container, debugDescription: "Tool errors require success: false")
            }
            self = .errorMessage(try container.decode(String.self, forKey: .errorMessage))
        case .success:
            preconditionFailure("success is not a result representation")
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .contentItems(value):
            try container.encode(value.contentItems, forKey: .contentItems)
            try container.encode(value.success, forKey: .success)
        case let .structuredContent(value, success):
            try container.encode(value, forKey: .structuredContent)
            try container.encode(success, forKey: .success)
        case let .errorMessage(message):
            try container.encode(message, forKey: .errorMessage)
            try container.encode(false, forKey: .success)
        }
    }
}
