/// MCP startup status retaining the full unsigned wire range for elapsed time.
public struct McpServerStatusUpdatedNotificationValue: Codable, Hashable, Sendable {
    public var durationMs: UInt64?
    public var environmentId: String?
    public var error: String?
    public var failureReason: Components.Schemas.McpServerStartupFailureReason?
    public var name: String
    public var status: Components.Schemas.McpServerStartupState
    public var threadId: String?

    public init(
        durationMs: UInt64? = nil,
        environmentId: String? = nil,
        error: String? = nil,
        failureReason: Components.Schemas.McpServerStartupFailureReason? = nil,
        name: String,
        status: Components.Schemas.McpServerStartupState,
        threadId: String? = nil
    ) {
        self.durationMs = durationMs
        self.environmentId = environmentId
        self.error = error
        self.failureReason = failureReason
        self.name = name
        self.status = status
        self.threadId = threadId
    }

    public enum CodingKeys: String, CodingKey {
        case durationMs, environmentId, error, failureReason, name, status, threadId
    }
}
