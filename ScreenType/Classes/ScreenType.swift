//
//  ScreenType.swift
//  ScreenType
//
//  Created by Stein, Maxwell on 10/11/17.
//  Copyright © 2017 Maxwell Stein. All rights reserved.
//

import UIKit

/// The screen sizes for all available iPhone's and iPad's
///
/// - iPhone3_5: 3.5 inch iPhone (4, 4S)
/// - iPhone4_0: 4.0 inch iPhone (5, 5S, 5C, SE)
/// - iPhone4_7: 4.7 inch iPhone (6, 7, 8, SE 2nd and 3rd generation)
/// - iPhone5_4: 5.4 inch iPhone (12 mini, 13 mini, Duo outer display)
/// - iPhone5_5: 5.5 inch iPhone (6+, 7+, 8+)
/// - iPhone5_8: 5.8 inch iPhone (X, XS, 11 Pro)
/// - iPhone6_1: 6.1 inch iPhone (XR, 11, 12, 12 Pro, 13, 13 Pro, 14, 14 Pro, 15, 15 Pro, 16, 16e, 17e)
/// - iPhone6_3: 6.3 inch iPhone (16 Pro, 17, 17 Pro, 18 Pro)
/// - iPhone6_5: 6.5 inch iPhone (XS Max, 11 Pro Max, Air)
/// - iPhone6_7: 6.7 inch iPhone (12 Pro Max, 13 Pro Max, 14 Plus, 14 Pro Max, 15 Plus, 15 Pro Max, 16 Plus)
/// - iPhone6_9: 6.9 inch iPhone (16 Pro Max, 17 Pro Max, 18 Pro Max)
/// - iPhone7_6: 7.6 inch iPhone (Duo inner display)
/// - iPad8_3: 8.3 inch iPad mini (6th generation, A17 Pro)
/// - iPad8_5: 8.5 inch iPad mini (A20 Pro)
/// - iPad9_7: 9.7 inch iPad, and 7.9 inch iPad mini
/// - iPad10_2: 10.2 inch iPad (7th, 8th and 9th generation)
/// - iPad10_5: 10.5 inch iPad
/// - iPad10_9: 10.9 inch iPad (10th generation, A16) and iPad Air (4th generation and later), sold as 11 inch since 2024
/// - iPad11_0: 11 inch iPad Pro
/// - iPad12_9: 12.9 inch iPad Pro, and 13 inch iPad Air
/// - iPad13_0: 13 inch iPad Pro (M4, M5)
/// - unknown: Couldn't determine device
@objc public enum ScreenType: Int {
    /// 3.5 inch iPhone (4, 4S)
    case iPhone3_5

    /// 4.0 inch iPhone (5, 5S, 5C, SE)
    case iPhone4_0

    /// 4.7 inch iPhone (6, 7, 8, SE 2nd and 3rd generation)
    case iPhone4_7

    /// 5.4 inch iPhone (12 mini, 13 mini, Duo outer display)
    case iPhone5_4

    /// 5.5 inch iPhone (6+, 7+, 8+)
    case iPhone5_5

    /// 5.8 inch iPhone (X, XS, 11 Pro)
    case iPhone5_8

    /// 6.1 inch iPhone (XR, 11, 12, 12 Pro, 13, 13 Pro, 14, 14 Pro, 15, 15 Pro, 16, 16e, 17e)
    case iPhone6_1

    /// 6.3 inch iPhone (16 Pro, 17, 17 Pro, 18 Pro)
    case iPhone6_3

    /// 6.5 inch iPhone (XS Max, 11 Pro Max, Air)
    case iPhone6_5

    /// 6.7 inch iPhone (12 Pro Max, 13 Pro Max, 14 Plus, 14 Pro Max, 15 Plus, 15 Pro Max, 16 Plus)
    case iPhone6_7

    /// 6.9 inch iPhone (16 Pro Max, 17 Pro Max, 18 Pro Max)
    case iPhone6_9

    /// 7.6 inch iPhone (Duo inner display)
    case iPhone7_6

    /// 8.3 inch iPad mini (6th generation, A17 Pro)
    case iPad8_3

    /// 8.5 inch iPad mini (A20 Pro)
    case iPad8_5

    /// 9.7 inch iPad, and 7.9 inch iPad mini
    case iPad9_7

    /// 10.2 inch iPad (7th, 8th and 9th generation)
    case iPad10_2

    /// 10.5 inch iPad
    case iPad10_5

    /// 10.9 inch iPad (10th generation, A16) and iPad Air (4th generation and later), sold as 11 inch since 2024
    case iPad10_9

    /// 11 inch iPad Pro
    case iPad11_0

    /// 12.9 inch iPad Pro, and 13 inch iPad Air
    case iPad12_9

    /// 13 inch iPad Pro (M4, M5)
    case iPad13_0

    /// Couldn't determine device
    case unknown
}

extension ScreenType: Comparable {
    public static func < (lhs: ScreenType, rhs: ScreenType) -> Bool {
        return lhs.rawValue < rhs.rawValue
    }
}

extension UIScreen {
    /// Gets the iPhone / iPad screen type for the currently running device
    ///
    /// On iPhone Duo this keeps describing the outer display while the phone is open, because `UIScreen.main` does.
    /// Use `screenType` on your window scene's screen to follow the display your app is on.
    @objc public static var current: ScreenType {
        return main.screenType
    }

    /// Gets the iPhone / iPad screen type for this screen
    @objc public var screenType: ScreenType {
        let type = screenTypeFromPoints
        // Display Zoom and More Space change the size in points, so fall back to the size in pixels
        return type == .unknown ? screenTypeFromPixels : type
    }

    private var screenTypeFromPoints: ScreenType {
        let screenLongestSide: CGFloat = max(bounds.width, bounds.height)
        switch screenLongestSide {
        case 480:
            return .iPhone3_5
        case 568:
            return .iPhone4_0
        case 667:
            return .iPhone4_7
        case 678:
            return .iPhone5_4
        case 736:
            return .iPhone5_5
        case 812:
            // The 12 mini and 13 mini have the same size in points as the 5.8 inch iPhones
            return max(nativeBounds.width, nativeBounds.height) == 2340 ? .iPhone5_4 : .iPhone5_8
        case 844, 852:
            return .iPhone6_1
        case 874:
            return .iPhone6_3
        case 896:
            return scale == 3 ? .iPhone6_5 : .iPhone6_1
        case 912:
            return .iPhone6_5
        case 926, 932:
            return .iPhone6_7
        case 951:
            return .iPhone7_6
        case 956:
            return .iPhone6_9
        case 1024:
            return .iPad9_7
        case 1080:
            return .iPad10_2
        case 1112:
            return .iPad10_5
        case 1133:
            return .iPad8_3
        case 1158:
            return .iPad8_5
        case 1180:
            return .iPad10_9
        case 1194, 1210:
            return .iPad11_0
        case 1366:
            return .iPad12_9
        case 1376:
            return .iPad13_0
        default:
            return .unknown
        }
    }

    /// Only needs the devices whose size in points can change to one that isn't listed above
    private var screenTypeFromPixels: ScreenType {
        switch max(nativeBounds.width, nativeBounds.height) {
        case 2340:
            return .iPhone5_4
        case 2436:
            return .iPhone5_8
        case 1792, 2532, 2556:
            return .iPhone6_1
        case 2622:
            return .iPhone6_3
        case 2688, 2736:
            return .iPhone6_5
        case 2778, 2796:
            return .iPhone6_7
        case 2868:
            return .iPhone6_9
        case 2266:
            return .iPad8_3
        case 2316:
            return .iPad8_5
        case 2360:
            return .iPad10_9
        case 2388, 2420:
            return .iPad11_0
        case 2732:
            return .iPad12_9
        case 2752:
            return .iPad13_0
        default:
            return .unknown
        }
    }
}
