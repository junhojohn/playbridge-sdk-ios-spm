// swift-tools-version: 6.0
// playbridge-sdk-ios 의 scripts/deploy.py 가 생성한 파일. 직접 수정하지 말 것
import PackageDescription

let releaseUrl = "https://github.com/junhojohn/playbridge-sdk-ios-spm/releases/download/0.0.13-uat"

let ump: Target.Dependency = .product(
    name: "GoogleUserMessagingPlatform",
    package: "swift-package-manager-google-user-messaging-platform"
)
let googleMobileAds: Target.Dependency = .product(
    name: "GoogleMobileAds",
    package: "swift-package-manager-google-mobile-ads"
)

// binaryTarget 은 의존성을 가질 수 없어서, 필요한 바이너리를 묶어 주는 타겟(*Target)을 제품으로 내보낸다.
let package = Package(
    name: "playbridge-sdk-ios-spm",
    platforms: [.iOS("15.0")],
    products: [
        .library(name: "CommonSDK", targets: ["CommonSDKTarget"]),
        .library(name: "PlayBridgeSDK", targets: ["PlayBridgeSDKTarget"]),
        .library(name: "AdmobAdapterSDK", targets: ["AdmobAdapterSDKTarget"]),
        .library(name: "PlayBridgeUnityAgent", targets: ["PlayBridgeUnityAgentTarget"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/googleads/swift-package-manager-google-user-messaging-platform.git",
            from: "3.1.0"
        ),
        .package(
            url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git",
            from: "13.13.0"
        ),
    ],
    targets: [
        .target(name: "CommonSDKTarget", dependencies: ["CommonSDK", ump]),
        .target(name: "PlayBridgeSDKTarget", dependencies: ["PlayBridgeSDK", "CommonSDKTarget"]),
        .target(name: "AdmobAdapterSDKTarget", dependencies: ["AdmobAdapterSDK", "CommonSDKTarget", googleMobileAds]),
        .target(name: "PlayBridgeUnityAgentTarget", dependencies: ["PlayBridgeUnityAgent", "PlayBridgeSDKTarget"]),
        .binaryTarget(
            name: "CommonSDK",
            url: "\(releaseUrl)/CommonSDK.xcframework.zip",
            checksum: "c291360dd23bc5798952725b810be26d38ed5774b3a2ff71b4b5e5faffa1fcc1"
        ),
        .binaryTarget(
            name: "PlayBridgeSDK",
            url: "\(releaseUrl)/PlayBridgeSDK.xcframework.zip",
            checksum: "b45edb38c9011eac76a7842c8fbf8389e8b414407afa5d9558052465e5aea836"
        ),
        .binaryTarget(
            name: "AdmobAdapterSDK",
            url: "\(releaseUrl)/AdmobAdapterSDK.xcframework.zip",
            checksum: "18e6069d021e8dea2ac797e8bdf967d20876563c7ca2b1931ede0a95eccf5382"
        ),
        .binaryTarget(
            name: "PlayBridgeUnityAgent",
            url: "\(releaseUrl)/PlayBridgeUnityAgent.xcframework.zip",
            checksum: "39034f663de9a4e53bfa3aad3dbd40333262e0a569939a2e036cf13c5c1d259e"
        ),
    ]
)
