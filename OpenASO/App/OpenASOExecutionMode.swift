enum OpenASOExecutionMode: Equatable, Sendable {
    static let mcpStdioArgument = "--mcp-stdio"
    static let mcpHTTPArgument = "--mcp-http"

    case graphical
    case mcpStdio
    case mcpHTTP
    case backgroundRefresh

    init(arguments: [String]) {
        if arguments.contains(BackgroundRefreshRuntime.argument) {
            self = .backgroundRefresh
        } else if arguments.contains(Self.mcpHTTPArgument) {
            self = .mcpHTTP
        } else if arguments.contains(Self.mcpStdioArgument) {
            self = .mcpStdio
        } else {
            self = .graphical
        }
    }

    var suppressesApplicationUI: Bool {
        self != .graphical
    }
}
