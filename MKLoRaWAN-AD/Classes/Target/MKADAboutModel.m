//
//  MKADAboutModel.m
//  MKLoRaWAN-AD_Example
//
//  Created by aa on 2026/11/24.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKADAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKADAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW013-SB";
        self.appVersionLabel = [@"APP Version:" stringByAppendingString:kAppVersion];
        self.firmwareLabel = @"FW Version:V1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-AD", @"MKADAboutModel", @"ad_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-AD", @"MKADAboutModel", @"ad_aboutBottomIcon.png");
}

@end
