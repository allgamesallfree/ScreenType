//
//  ScreenTypeObjectiveCViewController.m
//  ScreenType_Example
//
//  Created by Stein, Maxwell on 10/16/17.
//  Copyright © 2017 CocoaPods. All rights reserved.
//

#import "ScreenTypeObjectiveCViewController.h"
#import "ScreenType-Swift.h"
#import <os/log.h>

@interface ScreenTypeObjectiveCViewController ()

@end

@implementation ScreenTypeObjectiveCViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.

    if ([UIScreen current] == ScreenTypeIPhone6_3) {
        os_log_info(OS_LOG_DEFAULT, "Screen type is iPhone 6.3 inch");
    }

    if ([UIScreen current] > ScreenTypeIPhone6_1) {
        os_log_info(OS_LOG_DEFAULT, "Screen is larger than an iPhone 6.1 inch");
    }
}

@end
