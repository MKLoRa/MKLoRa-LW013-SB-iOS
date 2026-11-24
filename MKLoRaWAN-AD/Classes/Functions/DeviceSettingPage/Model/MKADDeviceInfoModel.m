//
//  MKADDeviceInfoModel.m
//  MKLoRaWAN-AD_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKADDeviceInfoModel.h"

#import "MKMacroDefines.h"

#import "MKADInterface.h"

#import "MKLoRaUpdateController.h"
#import "MKLoRaDebuggerController.h"

#import "MKADUpdateModel.h"
#import "MKADDebuggerModel.h"
#import "MKADBatteryConsumptionController.h"
#import "MKADSelftestController.h"

@interface MKADDeviceInfoModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKADDeviceInfoModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readMacAddress]) {
            [self operationFailedBlockWithMsg:@"Read mac address error" block:failedBlock];
            return ;
        }
        if (![self readDeviceModel]) {
            [self operationFailedBlockWithMsg:@"Read device model error" block:failedBlock];
            return ;
        }
        if (![self readSoftware]) {
            [self operationFailedBlockWithMsg:@"Read software error" block:failedBlock];
            return ;
        }
        if (![self readHardware]) {
            [self operationFailedBlockWithMsg:@"Read hardware error" block:failedBlock];
            return ;
        }
        if (![self readVoltage]) {
            [self operationFailedBlockWithMsg:@"Read Voltage error" block:failedBlock];
            return ;
        }
        if (![self readFirmware]) {
            [self operationFailedBlockWithMsg:@"Read firmware error" block:failedBlock];
            return ;
        }
        if (![self readManu]) {
            [self operationFailedBlockWithMsg:@"Read manu error" block:failedBlock];
            return ;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - MKLoRaDeviceInfoPageProtocol

- (BOOL)deviceInfoPageShouldHandleFirmwareTap {
    MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
    vc.protocol = [[MKADUpdateModel alloc] init];
    [self.deviceInfoController.navigationController pushViewController:vc animated:YES];
    return YES;
}

- (void)deviceInfoPageDidSelectBatteryConsumption {
    MKADBatteryConsumptionController *vc = [[MKADBatteryConsumptionController alloc] init];
    [self.deviceInfoController.navigationController pushViewController:vc animated:YES];
}

- (void)deviceInfoPageDidSelectDebuggerWithMacAddress:(NSString *)macAddress {
    MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
    MKADDebuggerModel *debuggerModel = [[MKADDebuggerModel alloc] init];
    debuggerModel.macAddress = macAddress;
    vc.protocol = debuggerModel;
    [self.deviceInfoController.navigationController pushViewController:vc animated:YES];
}

- (void)deviceInfoPageDidTripleTap {
    MKADSelftestController *vc = [[MKADSelftestController alloc] init];
    [self.deviceInfoController.navigationController pushViewController:vc animated:YES];
}

- (BOOL)deviceInfoPageShouldObserveDFUNotification {
    return YES;
}

- (nullable NSString *)deviceInfoPageStartDfuNotificationName {
    return @"mk_ad_startDfuProcessNotification";
}

#pragma mark - interface

- (BOOL)readMacAddress {
    __block BOOL success = NO;
    [MKADInterface ad_readMacAddressWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.macAddress = returnData[@"result"][@"macAddress"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readDeviceModel {
    __block BOOL success = NO;
    [MKADInterface ad_readDeviceModelWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.productMode = returnData[@"result"][@"modeID"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readSoftware {
    __block BOOL success = NO;
    [MKADInterface ad_readSoftwareWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.software = returnData[@"result"][@"software"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFirmware {
    __block BOOL success = NO;
    [MKADInterface ad_readFirmwareWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.firmware = returnData[@"result"][@"firmware"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readHardware {
    __block BOOL success = NO;
    [MKADInterface ad_readHardwareWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.hardware = returnData[@"result"][@"hardware"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readVoltage {
    __block BOOL success = NO;
    [MKADInterface ad_readBatteryVoltageWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.voltage = returnData[@"result"][@"voltage"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readManu {
    __block BOOL success = NO;
    [MKADInterface ad_readManufacturerWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.manu = returnData[@"result"][@"manufacturer"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"deviceInformation"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    });
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("deviceInfoParamsQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
