# PlayBridge iOS SDK 연동 가이드

- iOS 15.0 이상, Xcode 26.2 이상
- Swift Package Manager

## 설치

Xcode 의 File > Add Package Dependencies… 에서 아래 주소를 추가하고 필요한 product 를 선택한다.

```
https://github.com/junhojohn/playbridge-sdk-ios-spm.git
```

| product | 용도 |
|---|---|
| `PlayBridgeSDK` | 필수 |
| `AdmobAdapterSDK` | AdMob 미디에이션을 쓸 때 |
| `PlayBridgeUnityAgent` | Unity 에서 쓸 때 |

`CommonSDK` 는 자동으로 포함되므로 따로 선택하지 않아도 된다.

`Package.swift` 에 직접 적을 때는 버전을 지정한다. 테스트용(uat) 버전에는 `-uat` 가 붙는다.

```swift
.package(url: "https://github.com/junhojohn/playbridge-sdk-ios-spm.git", exact: "0.0.13")      // real
.package(url: "https://github.com/junhojohn/playbridge-sdk-ios-spm.git", exact: "0.0.13-uat")  // uat
```

- 앱 타겟의 Other Linker Flags 에 `-ObjC` 를 추가한다. (Google Mobile Ads SDK 요구사항)
- `AdmobAdapterSDK` 를 쓰면 Info.plist 에 `GADApplicationIdentifier`(AdMob iOS 앱 ID)를 넣는다. 없으면 AdMob SDK 가 앱을 종료시킨다.

## Swift (UIKit)

```swift
import PlayBridgeSDK

PlayBridgeAds.initialize { status in
    print(status?.statusCode ?? 0)
}

let bannerView = PlayBridgeBannerView()
bannerView.setPlayBridgeBannerViewListener(self)   // 약한 참조
view.addSubview(bannerView)

let adRequest = try PlayBridgeAdRequest.Builder()
    .setPlacementUid("placement-uid")
    .setPlacementName("placement-name")
    .setPublisherUid("publisher-uid")
    .build()
bannerView.load(adRequest)
```

## SwiftUI

```swift
PlayBridgeBanner(adRequest: adRequest, listener: listener)
    .frame(height: 50)
```

## Storyboard

UIView 의 Custom Class 를 `PlayBridgeBannerView`, Module 을 `PlayBridgeSDK` 로 지정하고 `@IBOutlet` 으로 연결한다.

## Objective-C

```objc
@import PlayBridgeSDK;

[PlayBridgeAds initializeWithCompletion:^(PlayBridgeOnInitStatus *status) { }];

PlayBridgeAdRequestBuilder *builder = [[PlayBridgeAdRequestBuilder alloc] init];
[[[builder setPlacementUid:@"placement-uid"] setPlacementName:@"placement-name"] setPublisherUid:@"publisher-uid"];
PlayBridgeAdRequest *adRequest = [builder buildAndReturnError:&error];
[bannerView load:adRequest];
```

## Unity (C#)

Android 의 `classes.jar` 에 해당하는 파일은 필요 없다. C# 이 SDK 의 C 함수를 직접 호출한다.
패키지는 Unity 가 내보낸 Xcode 프로젝트의 `UnityFramework` 타겟에 연결한다.

```csharp
delegate void InitCallback(int statusCode);
delegate void BannerCallback(int bannerId, int eventType, int errorCode);

[DllImport("__Internal")] static extern void PlayBridgeUnityAds_Init(InitCallback callback);
[DllImport("__Internal")] static extern int  PlayBridgeUnityBannerView_Create(BannerCallback callback);
[DllImport("__Internal")] static extern void PlayBridgeUnityBannerView_Load(int bannerId, string placementUid, string placementName, string publisherUid);
[DllImport("__Internal")] static extern void PlayBridgeUnityBannerView_Show(int bannerId);
[DllImport("__Internal")] static extern void PlayBridgeUnityBannerView_Destroy(int bannerId);

// 콜백은 static 메서드에 [AOT.MonoPInvokeCallback(typeof(...))] 를 붙여 넘긴다.
```
