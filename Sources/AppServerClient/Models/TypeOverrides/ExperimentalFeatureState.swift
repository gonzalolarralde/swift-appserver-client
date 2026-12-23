/// A compact feature page can mix positional rows and full records with display text.
public enum ExperimentalFeatureStateValue: Codable, Hashable, Sendable {
    case compact(name: String, stage: Components.Schemas.ExperimentalFeatureStage, enabled: Bool, defaultEnabled: Bool)
    case full(Components.Schemas.ExperimentalFeature)

    public init(from decoder: any Decoder) throws {
        if var row = try? decoder.unkeyedContainer() {
            self = .compact(
                name: try row.decode(String.self),
                stage: try row.decode(Components.Schemas.ExperimentalFeatureStage.self),
                enabled: try row.decode(Bool.self),
                defaultEnabled: try row.decode(Bool.self)
            )
            guard row.isAtEnd else {
                throw DecodingError.dataCorruptedError(in: row, debugDescription: "Expected four feature fields")
            }
        } else {
            self = .full(try Components.Schemas.ExperimentalFeature(from: decoder))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .compact(name, stage, enabled, defaultEnabled):
            var row = encoder.unkeyedContainer()
            try row.encode(name)
            try row.encode(stage)
            try row.encode(enabled)
            try row.encode(defaultEnabled)
        case let .full(feature):
            try feature.encode(to: encoder)
        }
    }
}
