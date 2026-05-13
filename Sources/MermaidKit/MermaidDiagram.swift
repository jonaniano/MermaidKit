import Foundation

public struct MermaidDiagram: Equatable, Sendable {
    public enum DiagramKind: Equatable, Sendable {
        case flowchart
        case sequence
        case classDiagram
        case stateDiagram
        case entityRelationship
        case unknown(String)
    }

    public let source: String
    public let kind: DiagramKind

    public init(source: String) {
        self.source = source
        self.kind = MermaidDiagram.detectKind(in: source)
    }

    private static func detectKind(in source: String) -> DiagramKind {
        guard let firstLine = source
            .split(whereSeparator: \.isNewline)
            .map({ String($0).trimmingCharacters(in: .whitespacesAndNewlines) })
            .first(where: { !$0.isEmpty && !$0.hasPrefix("%%") })
        else {
            return .unknown("")
        }

        if firstLine.hasPrefix("graph ") || firstLine.hasPrefix("flowchart ") {
            return .flowchart
        }

        if firstLine.hasPrefix("sequenceDiagram") {
            return .sequence
        }

        if firstLine.hasPrefix("classDiagram") {
            return .classDiagram
        }

        if firstLine.hasPrefix("stateDiagram") || firstLine.hasPrefix("stateDiagram-v2") {
            return .stateDiagram
        }

        if firstLine.hasPrefix("erDiagram") {
            return .entityRelationship
        }

        return .unknown(firstLine)
    }
}
