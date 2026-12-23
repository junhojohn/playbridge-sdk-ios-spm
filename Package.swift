// swift-tools-version: 6.0
// playbridge-sdk-ios 의 scripts/deploy.py 가 생성한 파일. 직접 수정하지 말 것
import PackageDescription

let releaseUrl = "https://github.com/junhojohn/playbridge-sdk-ios-spm/releases/download/0.0.13"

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
            checksum: "9257d9bdca6e0235fc1c9865111e895179ea89ce93219d622193e10cbd93b036"
        ),
        .binaryTarget(
            name: "PlayBridgeSDK",
            url: "\(releaseUrl)/PlayBridgeSDK.xcframework.zip",
            checksum: "47c475e2f4a7870d3e11e2012b7993978474ab0987684d73904ae99cbfb12131"
        ),
        .binaryTarget(
            name: "AdmobAdapterSDK",
            url: "\(releaseUrl)/AdmobAdapterSDK.xcframework.zip",
            checksum: "2f8b0b562f08291210acd859fa2d405e9a56703676eafaee1c7cb1e1814aa174"
        ),
        .binaryTarget(
            name: "PlayBridgeUnityAgent",
            url: "\(releaseUrl)/PlayBridgeUnityAgent.xcframework.zip",
            checksum: "537cf3f69cf52facff8b6db61ea8656d4ec0b2f3dae55fb4ee3aad0b68011b2c"
        ),
    ]
)
