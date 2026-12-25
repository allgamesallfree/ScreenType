//
//  ScreenTypeDisplayViewController.swift
//  ScreenType_Example
//
//  Created by Maxwell Stein on 10/8/17.
//  Copyright © 2017 Maxwell Stein. All rights reserved.
//

import UIKit
import os
import ScreenType

class ScreenTypeDisplayViewController: UIViewController {

    @IBOutlet weak var screenTypeLabel: UILabel!

    private let logger = Logger(subsystem: "com.maxstein.ScreenType-Example", category: "Screen")

    override func viewDidLoad() {
        super.viewDidLoad()

        displayScreenType()
        addObjectiveCView()

        if UIScreen.current == .iPhone6_3 {
            logger.info("Screen type is iPhone 6.3 inch")
        }

        if UIScreen.current == .iPhone6_3 || UIScreen.current == .iPhone6_9 {
            logger.info("Screen type is either iPhone 6.3 inch or 6.9 inch")
        }

        if UIScreen.current < .iPhone6_3 {
            logger.info("Screen is smaller than an iPhone 6.3 inch")
        }

        if UIScreen.current >= .iPad11_0 && UIScreen.current != .unknown {
            logger.info("Screen type is iPad 11.0 inch or larger")
        }

        if UIScreen.current < .iPad8_3 {
            logger.info("Screen type is an iPhone")
        }
    }

    private func addObjectiveCView() {
        let objectiveCViewController = ScreenTypeObjectiveCViewController()
        addChild(objectiveCViewController)
        view.addSubview(objectiveCViewController.view)
        objectiveCViewController.didMove(toParent: self)
    }

    /// Gets the current iPhone/iPad screen type and displays it
    private func displayScreenType() {
        let screenName: String = {
            switch UIScreen.current {
            case .iPhone3_5:
                return "iPhone 3.5 inch"
            case .iPhone4_0:
                return "iPhone 4.0 inch"
            case .iPhone4_7:
                return "iPhone 4.7 inch"
            case .iPhone5_4:
                return "iPhone 5.4 inch"
            case .iPhone5_5:
                return "iPhone 5.5 inch"
            case .iPhone5_8:
                return "iPhone 5.8 inch"
            case .iPhone6_1:
                return "iPhone 6.1 inch"
            case .iPhone6_3:
                return "iPhone 6.3 inch"
            case .iPhone6_5:
                return "iPhone 6.5 inch"
            case .iPhone6_7:
                return "iPhone 6.7 inch"
            case .iPhone6_9:
                return "iPhone 6.9 inch"
            case .iPhone7_6:
                return "iPhone 7.6 inch"
            case .iPad8_3:
                return "iPad 8.3 inch"
            case .iPad8_5:
                return "iPad 8.5 inch"
            case .iPad9_7:
                return "iPad 9.7 inch"
            case .iPad10_2:
                return "iPad 10.2 inch"
            case .iPad10_5:
                return "iPad 10.5 inch"
            case .iPad10_9:
                return "iPad 10.9 inch"
            case .iPad11_0:
                return "iPad 11.0 inch"
            case .iPad12_9:
                return "iPad 12.9 inch"
            case .iPad13_0:
                return "iPad 13.0 inch"
            case .unknown:
                return "unknown"
            }
        }()
        screenTypeLabel.text = screenName
    }

}
