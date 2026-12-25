# ScreenType

![ScreenType](https://raw.githubusercontent.com/allgamesallfree/ScreenType/master/ScreenType.gif "ScreenType")

[![Version](https://img.shields.io/cocoapods/v/ScreenType.svg?style=flat)](https://cocoapods.org/pods/ScreenType)
[![License](https://img.shields.io/cocoapods/l/ScreenType.svg?style=flat)](https://cocoapods.org/pods/ScreenType)
[![Platform](https://img.shields.io/cocoapods/p/ScreenType.svg?style=flat)](https://cocoapods.org/pods/ScreenType)

Easily distinguish between iPhone models in Objective-C and Swift.

Read the article: [Easily distinguish between iPhone models](https://blog.maxste.in/p/easily-distinguish-between-iphone)

## Example

To demo the example project, clone or download the repo, and open "*ScreenType.xcworkspace*" from the "*Example*" directory.

## Requirements

iOS 15.0+ and a current version of Xcode

For older versions of iOS, use ScreenType 1.1.0, which supports iOS 9.0 and later.

## Installation

ScreenType is available through [CocoaPods](https://cocoapods.org/pods/ScreenType). To install
it, simply add the following line to your Podfile:

```ruby
pod 'ScreenType'
```

CocoaPods no longer accepts new versions, so that line installs 1.1.0, which supports devices up to the iPhone XS Max and iPhone XR. For the latest devices, install from this repository instead:

```ruby
pod 'ScreenType', :git => 'https://github.com/allgamesallfree/ScreenType.git'
```

### Manual Installation

Install ScreenType manually by importing [ScreenType.swift](https://github.com/allgamesallfree/ScreenType/blob/master/ScreenType/Classes/ScreenType.swift) into your project

## Usage

### Swift

If you're using Cocoapods add: `import ScreenType` prior to using ScreenType in your file.

```Swift
// Check for a specific model
if UIScreen.current == .iPhone5_8 {
    print("Screen type is iPhone X, XS or 11 Pro")
}

// Check for multiple models
if UIScreen.current == .iPhone4_7 || UIScreen.current == .iPhone5_5 {
    print("Screen type is either iPhone 6/7/8 or 6/7/8 Plus")
}

// Find all models smaller than a certain screen size
if UIScreen.current < .iPhone4_7 {
    print("Screen is smaller than an iPhone 6/7/8")
}

// Find all models larger than or equal to a certain screen size
// (.unknown compares as larger than every known screen)
if UIScreen.current >= .iPad10_5 && UIScreen.current != .unknown {
    print("Screen type is iPad 10.5 or larger")
}

```

### Objective-C

You'll need a [bridging header](https://www.hackingwithswift.com/example-code/language/how-to-create-an-objective-c-bridging-header-to-use-code-in-swift) in order to use ScreenType in Objective-C. 

If you're using Cocoapods add `@import ScreenType;` to the top of your file as well.

```Objective-C
// Check for a specific model
if ([UIScreen current] == ScreenTypeIPhone5_8) {
    NSLog(@"Screen Type is iPhone X, XS or 11 Pro");
}

// Find all models larger than a certain screen size
if ([UIScreen current] > ScreenTypeIPhone4_0) {
    NSLog(@"Screen is larger than an iPhone 5/S/C");
}
```

### iPhone Duo

iPhone Duo has two displays, and `UIScreen.current` keeps describing the outer one while the phone is open. Ask the screen your window is on instead:

```Swift
if view.window?.windowScene?.screen.screenType == .iPhone7_6 {
    print("iPhone Duo is open")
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

Max Stein | [maxste.in](https://maxste.in) | [Twitter](https://twitter.com/maxsteinapps)

## License

ScreenType is available under the MIT license. See the LICENSE file for more info.
