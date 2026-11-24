//
//  MKADUpdateModel.m
//  MKLoRaWAN-AD_Example
//
//  Created by aa on 2026/11/24.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKADUpdateModel.h"

#import "MKADCentralManager.h"

@implementation MKADUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKADCentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_ad_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKADCentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKADCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_ad_centralDeallocNotification" object:nil];
}

@end
