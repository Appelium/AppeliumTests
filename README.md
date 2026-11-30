# AppeliumTests iOS SDK

AppeliumTests [records your XCUITests](https://www.appelium.com/ui-tests-recording) for [Appelium](https://www.appelium.com/), the mobile app quality platform hosted in Switzerland: a video of every test, the logs of the test runner and the app, and a screenshot at each failure. Appelium groups similar failures across runs and detects flaky tests.

## Installation

In Xcode, choose **File › Add Package Dependencies…**, enter `https://github.com/Appelium/AppeliumTests.git` and add the **AppeliumTestsKit** product to your **UI test target**, not to the app. The [integration guide](https://developer.appelium.com/documentation/tests/ios/integration/) also covers `Package.swift` and Carthage.

## Start the SDK

UI tests have no app delegate, so the SDK starts in a class that XCTest creates before the first test. Add it to your UI test target:

```swift
import AppeliumTestsKit

@MainActor
final class UITestsSetup: NSObject {

    override init() {
        super.init()

        AppeliumTests.start(apiKey: "YOUR_API_KEY")
    }

}
```

Then name the class in the `Info.plist` of your UI test bundle, after the name of the target's module:

```xml
<key>NSPrincipalClass</key>
<string>UITests.UITestsSetup</string>
```

Start the SDK only from this class: started from `setUp()`, it reports nothing. You find the API key in the settings of your application in the [Dashboard](https://dashboard.appelium.com/settings/applications). UI test recording is part of the [PRO and ENTERPRISE plans](https://www.appelium.com/pricing).

## Documentation

The [developer portal](https://developer.appelium.com/documentation/tests/ios/integration/) describes test plan names, parallel runs on several machines, [console logs](https://developer.appelium.com/documentation/tests/ios/console-logs/), [network logs](https://developer.appelium.com/documentation/tests/ios/network-logs/) and the [test helpers](https://developer.appelium.com/documentation/tests/ios/test-helpers/). The [release notes](https://developer.appelium.com/release-notes/) list what each version adds.

To see the console logs, network logs and crashes of the app in each test report, also add [AppeliumFeedback](https://github.com/Appelium/AppeliumFeedback) to the app. For Android UI tests, see [AppeliumTests for Android](https://github.com/Appelium/AppeliumTests-Android) and its [integration guide](https://developer.appelium.com/documentation/tests/android/integration/).
