import Testing
@testable import MermaidKit

@Test func detectsFlowchartDiagram() {
    let diagram = MermaidDiagram(source: "flowchart TD\n    A --> B")

    #expect(diagram.kind == .flowchart)
}

@Test func ignoresLeadingCommentsWhenDetectingKind() {
    let diagram = MermaidDiagram(source: "%% comment\n\nsequenceDiagram\n    Alice->>Bob: Hello")

    #expect(diagram.kind == .sequence)
}

