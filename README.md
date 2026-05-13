# MermaidKit

MermaidKit is a native macOS Swift package for parsing and rendering Mermaid diagrams without WebKit or embedded web views.

The project is intentionally early. The first milestone is to establish a Swift-native model, parser, layout pipeline, and renderer that can be embedded in AppKit or SwiftUI apps.

## Goals

- Render Mermaid diagrams natively on macOS.
- Avoid JavaScript runtimes, WebKit, and web views in host apps.
- Provide a stable Swift package API for parsing, layout, and rendering.
- Start with flowcharts, then expand support based on Mermaid usage and grammar complexity.

## Development

Requirements:

- macOS 13 or newer
- Swift 5.10 or newer

Run tests:

```sh
swift test
```

Local settings can be kept in `.env`; use `.env.example` as the committed template. Do not commit real secrets, tokens, signing assets, or machine-specific paths.

## License

MIT. See `LICENSE`.

