//
//  MKADDebuggerModel.m
//  MKLoRaWAN-AD_Example
//
//  Created by aa on 2026/11/24.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKADDebuggerModel.h"

#import "MKADCentralManager.h"
#import "MKLoRaLogDatabaseManager.h"

@interface MKADDebuggerModel ()<mk_ad_centralManagerLogDelegate>

@property (nonatomic, copy)void (^logBlock)(NSString *log);

@end

@implementation MKADDebuggerModel

#pragma mark - MKLoRaDebuggerPageProtocol
- (void)fetchLogDataWithSucBlock:(void (^)(NSArray<NSDictionary *> * _Nonnull))sucBlock
                     failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager readLocalLogsWithMacAddress:self.macAddress
                                               databaseName:@"MKADLogDB"
                                               tableName:@"MKADLogDataTable"
                                               sucBlock:sucBlock
                                            failedBlock:failedBlock];
}

- (void)deleteAllLogsWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager deleteDatasWithMacAddress:self.macAddress
                                             databaseName:@"MKADLogDB"
                                             tableName:@"MKADLogDataTable"
                                             sucBlock:sucBlock
                                          failedBlock:failedBlock];
}

- (void)insertLogDatas:(NSArray<NSDictionary *> *)logList
            macAddress:(NSString *)macAddress
             sucBlock:(void (^)(void))sucBlock
          failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager insertLogDatas:logList
                                macAddress:macAddress
                                  databaseName:@"MKADLogDB"
                                  tableName:@"MKADLogDataTable"
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
}

- (void)startDebuggerModeWithLogBlock:(void (^)(NSString * _Nonnull))logBlock {
    self.logBlock = logBlock;
    [MKADCentralManager shared].logDelegate = self;
    [[MKADCentralManager shared] notifyLogData:YES];
}

- (void)stopDebuggerMode {
    self.logBlock = nil;
    [[MKADCentralManager shared] notifyLogData:NO];
}

#pragma mark - mk_ad_centralManagerLogDelegate
- (void)mk_ad_receiveLog:(NSString *)deviceLog {
    if (!self.logBlock || deviceLog.length == 0) {
        return;
    }
    self.logBlock(deviceLog);
}

#pragma mark - getter
- (BOOL)isDeviceConnected {
    return ([MKADCentralManager shared].connectStatus == mk_ad_centralConnectStatusConnected);
}

#pragma mark - MKLoRaDebuggerPageProtocol optional
- (NSString *)debuggerModeStartNotificationName {
    return @"mk_ad_startDebuggerMode";
}

- (NSString *)debuggerModeStopNotificationName {
    return @"mk_ad_stopDebuggerMode";
}

- (NSString *)popToRootViewControllerNotificationName {
    return @"mk_ad_popToRootViewControllerNotification";
}

- (NSString *)peripheralConnectStateChangedNotificationName {
    return mk_ad_peripheralConnectStateChangedNotification;
}

@end
