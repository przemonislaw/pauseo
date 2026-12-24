// swift-tools-version: 5.9
// Tylko do testów logiki (`swift test`). Aplikację buduje Pauseo.xcodeproj.
import PackageDescription

let package = Package(
    name: "PauseoLogic",
    platforms: [.macOS(.v14), .iOS(.v17)],
    targets: [
        .target(
            name: "PauseoLogic",
            path: "Pauseo",
            sources: [
                "Models/EventStore.swift",
                "Models/UserPreferences.swift",
                "SupportCards/SupportCard.swift",
                "SupportCards/SupportCardLibrary.swift"
            ]
        ),
        .testTarget(name: "PauseoLogicTests", dependencies: ["PauseoLogic"], path: "Tests/PauseoLogicTests")
    ]
)
