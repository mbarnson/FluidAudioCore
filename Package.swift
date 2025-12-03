// swift-tools-version: 5.10
// FluidAudioCore - MIT-only subset of FluidAudio
// Removes ESpeakNG (GPL-3.0) and FluidAudioTTS to avoid license conflicts
// Original: https://github.com/FluidInference/FluidAudio
// Fork: https://github.com/mbarnson/FluidAudioCore
// Branch: mit-only (main tracks upstream)

import PackageDescription

let package = Package(
    name: "FluidAudioCore",
    platforms: [
        .macOS(.v14),
        .iOS(.v17),
    ],
    products: [
        // MIT-licensed core library only (ASR, VAD, Diarization)
        .library(
            name: "FluidAudioCore",
            targets: ["FluidAudioCore"]
        ),
    ],
    dependencies: [],
    targets: [
        // Core audio AI: ASR, VAD, Diarization - all MIT licensed
        .target(
            name: "FluidAudioCore",
            dependencies: [
                "FastClusterWrapper",
            ],
            path: "Sources/FluidAudio",
            exclude: [
                "Frameworks",
            ]
        ),
        // C++ clustering for speaker diarization
        .target(
            name: "FastClusterWrapper",
            path: "Sources/FastClusterWrapper",
            publicHeadersPath: "include"
        ),
        // REMOVED: ESpeakNG binaryTarget (GPL-3.0 licensed)
        // REMOVED: FluidAudioTTS target (depends on GPL ESpeakNG)
        // REMOVED: CLI targets (not needed for library consumers)
    ],
    cxxLanguageStandard: .cxx17
)
