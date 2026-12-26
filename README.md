# ScreenType

![ScreenType](https://raw.githubusercontent.com/allgamesallfree/ScreenType/master/ScreenType.gif "ScreenType")

[![Version](https://img.shields.io/github/v/tag/allgamesallfree/ScreenType.svg?style=flat&label=version)](https://github.com/allgamesallfree/ScreenType/tags)
[![License](https://img.shields.io/cocoapods/l/ScreenType.svg?style=flat)](https://cocoapods.org/pods/ScreenType)
[![Swift versions](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fallgamesallfree%2FScreenType%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/allgamesallfree/ScreenType)
[![Platforms](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fallgamesallfree%2FScreenType%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/allgamesallfree/ScreenType)

Easily distinguish between iPhone models in Objective-C and Swift.

Read the article: [Easily distinguish between iPhone models](https://blog.maxste.in/p/easily-distinguish-between-iphone)

## Example

To demo the example project, clone or download the repo, and open "*ScreenType.xcworkspace*" from the "*Example*" directory.

## Requirements

iOS 15.0+ and a current version of Xcode

For older versions of iOS, use ScreenType 1.1.0, which supports iOS 9.0 and later.

## Installation

### Swift Package Manager

In Xcode, choose **File > Add Package Dependencies…**, paste this address into the search field, and add the **ScreenType** library to your app:

```
https://github.com/allgamesallfree/ScreenType
```

Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/allgamesallfree/ScreenType", from: "2.0.0")
]
```

Then add `"ScreenType"` to your target's dependencies.

### CocoaPods

CocoaPods stopped accepting new versions in December 2026. This line still works, but it installs 1.1.0, which supports devices up to the iPhone XS Max and iPhone XR and won't be updated:

```ruby
pod 'ScreenType'
```

If your project still uses CocoaPods, you can get the latest version from this repository instead:

```ruby
pod 'ScreenType', :git => 'https://github.com/allgamesallfree/ScreenType.git', :tag => '2.0.0'
```

### Updating from 1.1.0

- ScreenType now needs iOS 15 or later.
- There are new screen types, so a `switch` that lists every one needs the new cases. The numbers behind the types changed too, so don't compare them with ones you saved.
- iPhone 12 mini and 13 mini are now `iPhone5_4` instead of `iPhone5_8`.
- Devices using Display Zoom now give their real type instead of a smaller device's.

### Manual Installation

Install ScreenType manually by importing [ScreenType.swift](https://github.com/allgamesallfree/ScreenType/blob/master/ScreenType/Classes/ScreenType.swift) into your project

## Usage

### Swift

If you installed ScreenType with Swift Package Manager or CocoaPods, add `import ScreenType` to the top of your file. The examples use Apple's `Logger`, which needs `import os`.

```Swift
import os
import ScreenType

let logger = Logger(subsystem: "com.example.MyApp", category: "Screen")

// Check for a specific screen
if UIScreen.current == .iPhone6_3 {
    logger.info("Screen type is iPhone 16 Pro, 17, 17 Pro or 18 Pro")
}

// Check for multiple screens
if UIScreen.current == .iPhone6_3 || UIScreen.current == .iPhone6_9 {
    logger.info("Screen is the size of an iPhone 18 Pro or 18 Pro Max")
}

// Find all models smaller than a certain screen size
if UIScreen.current < .iPhone6_3 {
    logger.info("Screen is smaller than an iPhone 18 Pro")
}

// Find all models larger than or equal to a certain screen size
// (.unknown compares as larger than every known screen)
if UIScreen.current >= .iPad11_0 && UIScreen.current != .unknown {
    logger.info("Screen type is iPad Pro 11 inch or larger")
}
```

### Objective-C

You'll need a [bridging header](https://www.hackingwithswift.com/example-code/language/how-to-create-an-objective-c-bridging-header-to-use-code-in-swift) in order to use ScreenType in Objective-C. 

If you installed ScreenType with Swift Package Manager or CocoaPods, add `@import ScreenType;` to the top of your file as well. `os_log` needs `#import <os/log.h>`.

```Objective-C
// Check for a specific screen
if ([UIScreen current] == ScreenTypeIPhone6_3) {
    os_log_info(OS_LOG_DEFAULT, "Screen type is iPhone 16 Pro, 17, 17 Pro or 18 Pro");
}

// Find all models larger than a certain screen size
if ([UIScreen current] > ScreenTypeIPhone6_1) {
    os_log_info(OS_LOG_DEFAULT, "Screen is larger than an iPhone 17e");
}
```

### Split View and resizable windows

`UIScreen.current` always describes the whole screen, even when your app only has part of it. Ask your window instead to get the largest iPhone or iPad screen that fits inside it:

```Swift
// A third of an iPad Pro 11 inch only has room for an iPhone screen
if let window = view.window, window.screenType < .iPad8_3 {
    logger.info("There's only room for an iPhone layout")
}
```

When your app fills the screen, this is the same as the screen's own type, unless Display Zoom leaves less room. Check it again when the size changes, for example in `viewDidLayoutSubviews`. It works on iPad and on an open iPhone Duo, and in Objective-C it's `window.screenType`. It's also the one to use when an iPhone-only app runs on an iPad, where `UIScreen.current` can be the iPad's screen.

### iPhone Duo

iPhone Duo has two displays, and `UIScreen.current` keeps describing the outer one while the phone is open. Ask the screen your window is on instead:

```Swift
if view.window?.windowScene?.screen.screenType == .iPhone7_6 {
    logger.info("iPhone Duo is open")
}
```

## Supported screens

| ScreenType | Devices |
| --- | --- |
| `iPhone3_5` | 3.5 inch iPhone (4, 4S) |
| `iPhone4_0` | 4.0 inch iPhone (5, 5S, 5C, SE) |
| `iPhone4_7` | 4.7 inch iPhone (6, 7, 8, SE 2nd and 3rd generation) |
| `iPhone5_4` | 5.4 inch iPhone (12 mini, 13 mini, Duo outer display) |
| `iPhone5_5` | 5.5 inch iPhone (6+, 7+, 8+) |
| `iPhone5_8` | 5.8 inch iPhone (X, XS, 11 Pro) |
| `iPhone6_1` | 6.1 inch iPhone (XR, 11, 12, 12 Pro, 13, 13 Pro, 14, 14 Pro, 15, 15 Pro, 16, 16e, 17e) |
| `iPhone6_3` | 6.3 inch iPhone (16 Pro, 17, 17 Pro, 18 Pro) |
| `iPhone6_5` | 6.5 inch iPhone (XS Max, 11 Pro Max, Air) |
| `iPhone6_7` | 6.7 inch iPhone (12 Pro Max, 13 Pro Max, 14 Plus, 14 Pro Max, 15 Plus, 15 Pro Max, 16 Plus) |
| `iPhone6_9` | 6.9 inch iPhone (16 Pro Max, 17 Pro Max, 18 Pro Max) |
| `iPhone7_6` | 7.6 inch iPhone (Duo inner display) |
| `iPad8_3` | 8.3 inch iPad mini (6th generation, A17 Pro) |
| `iPad8_5` | 8.5 inch iPad mini (A20 Pro) |
| `iPad9_7` | 9.7 inch iPad, and 7.9 inch iPad mini |
| `iPad10_2` | 10.2 inch iPad (7th, 8th and 9th generation) |
| `iPad10_5` | 10.5 inch iPad |
| `iPad10_9` | 10.9 inch iPad (10th generation, A16) and iPad Air (4th generation and later), sold as 11 inch since 2024 |
| `iPad11_0` | 11 inch iPad Pro |
| `iPad12_9` | 12.9 inch iPad Pro, and 13 inch iPad Air |
| `iPad13_0` | 13 inch iPad Pro (M4, M5) |

## Contributions

You are welcome to fork and submit pull requests

## Author

Max Stein | [maxste.in](https://maxste.in) | [X](https://x.com/maxsteinapps)

## License

ScreenType is available under the MIT license. See the LICENSE file for more info.
