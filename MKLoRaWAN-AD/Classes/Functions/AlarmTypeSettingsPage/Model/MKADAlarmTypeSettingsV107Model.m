//
//  MKADAlarmTypeSettingsV107Model.m
//  MKLoRaWAN-AD_Example
//
//  Created by aa on 2026/6/13.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKADAlarmTypeSettingsV107Model.h"

#import "MKMacroDefines.h"

#import "MKADInterface.h"
#import "MKADInterface+MKADConfig.h"

@interface MKADAlarmTypeSettingsV107Model ()

@property (nonatomic, assign)NSInteger alarmType;

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKADAlarmTypeSettingsV107Model

- (instancetype)initWithAlarmType:(NSInteger)alarmType {
    if (self = [super init]) {
        self.alarmType = alarmType;
    }
    return self;
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readFunctionSwitch]) {
            [self operationFailedBlockWithMsg:@"Read Fuction Switch Error" block:failedBlock];
            return;
        }
        if (![self readBuzzerTriggerType]) {
            [self operationFailedBlockWithMsg:@"Read Buzzer Trigger Type Error" block:failedBlock];
            return;
        }
        if (![self readLongPressTime]) {
            [self operationFailedBlockWithMsg:@"Read Long Press Time Error" block:failedBlock];
            return;
        }
        if (![self readReportDataLogic]) {
            [self operationFailedBlockWithMsg:@"Read Report Data Logic Error" block:failedBlock];
            return;
        }
        if (![self readContinuousReportInterval]) {
            [self operationFailedBlockWithMsg:@"Read Continuous Report Interval Error" block:failedBlock];
            return;
        }
        if (![self readEXitByReportMaxCount]) {
            [self operationFailedBlockWithMsg:@"Read EXit By Report Max Count Error" block:failedBlock];
            return;
        }
        if (![self readExitByReportMaxInterval]) {
            [self operationFailedBlockWithMsg:@"Read Exit By Report Max Interval Error" block:failedBlock];
            return;
        }
        if (![self readExitByAlarmDuration]) {
            [self operationFailedBlockWithMsg:@"Read Exit By Alarm Duration Error" block:failedBlock];
            return;
        }
        if (![self readExitByAlarmReportInterval]) {
            [self operationFailedBlockWithMsg:@"Read Exit By Alarm Report Interval Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configFunctionSwitch]) {
            [self operationFailedBlockWithMsg:@"Config Fuction Switch Error" block:failedBlock];
            return;
        }
        if (![self configBuzzerTriggerType]) {
            [self operationFailedBlockWithMsg:@"Config Buzzer Trigger Type Error" block:failedBlock];
            return;
        }
        if (![self configLongPressTime]) {
            [self operationFailedBlockWithMsg:@"Config Long Press Time Error" block:failedBlock];
            return;
        }
        if (![self configReportDataLogic]) {
            [self operationFailedBlockWithMsg:@"Config Report Data Logic Error" block:failedBlock];
            return;
        }
        if (![self configContinuousReportInterval]) {
            [self operationFailedBlockWithMsg:@"Config Continuous Report Interval Error" block:failedBlock];
            return;
        }
        if (![self configEXitByReportMaxCount]) {
            [self operationFailedBlockWithMsg:@"Config EXit By Report Max Count Error" block:failedBlock];
            return;
        }
        if (![self configExitByReportMaxInterval]) {
            [self operationFailedBlockWithMsg:@"Config EXit By Report Max Interval Error" block:failedBlock];
            return;
        }
        if (![self configExitByAlarmDuration]) {
            [self operationFailedBlockWithMsg:@"Config Exit By Alarm Duration Error" block:failedBlock];
            return;
        }
        if (![self configExitByAlarmReportInterval]) {
            [self operationFailedBlockWithMsg:@"Config Exit By Alarm Report Interval Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (BOOL)readFunctionSwitch {
    __block BOOL success = NO;
    [MKADInterface ad_readAlarmFunctionSwitchWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.isOn = [returnData[@"result"][@"isOn"] boolValue];
        self.exitAlarmByButton = [returnData[@"result"][@"exit"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFunctionSwitch {
    __block BOOL success = NO;
    [MKADInterface ad_configAlarmFunctionSwitch:self.isOn exitByButton:self.exitAlarmByButton alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBuzzerTriggerType {
    __block BOOL success = NO;
    [MKADInterface ad_readBuzzerTypeAlarmTriggerWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.triggerType = [returnData[@"result"][@"type"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBuzzerTriggerType {
    __block BOOL success = NO;
    [MKADInterface ad_configBuzzerTypeAlarmTrigger:self.triggerType alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLongPressTime {
    __block BOOL success = NO;
    [MKADInterface ad_readAlarmExitLongPressTimeWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.longPress = returnData[@"result"][@"time"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLongPressTime {
    __block BOOL success = NO;
    [MKADInterface ad_configAlarmExitLongPressTime:[self.longPress integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readReportDataLogic {
    __block BOOL success = NO;
    [MKADInterface ad_readAlarmReportingDataLogicWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.logic = [returnData[@"result"][@"logic"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configReportDataLogic {
    __block BOOL success = NO;
    [MKADInterface ad_configAlarmReportingDataLogic:self.logic alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readContinuousReportInterval {
    __block BOOL success = NO;
    [MKADInterface ad_readAlarmReportIntervalWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.continuousInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configContinuousReportInterval {
    __block BOOL success = NO;
    [MKADInterface ad_configAlarmReportInterval:[self.continuousInterval integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readEXitByReportMaxCount {
    __block BOOL success = NO;
    [MKADInterface ad_readAlarmExitByReportMaxCountWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.exitByReportCount = returnData[@"result"][@"count"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configEXitByReportMaxCount {
    __block BOOL success = NO;
    [MKADInterface ad_configAlarmExitByReportMaxCount:[self.exitByReportCount integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readExitByReportMaxInterval {
    __block BOOL success = NO;
    [MKADInterface ad_readAlarmExitByReportIntervalWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.exitByReportInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configExitByReportMaxInterval {
    __block BOOL success = NO;
    [MKADInterface ad_configAlarmExitByReportInterval:[self.exitByReportInterval integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readExitByAlarmDuration {
    __block BOOL success = NO;
    [MKADInterface ad_readAlarmExitByAlarmMaxDurationWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.exitByAlarmDuration = returnData[@"result"][@"duration"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configExitByAlarmDuration {
    __block BOOL success = NO;
    [MKADInterface ad_configAlarmExitByAlarmMaxDuration:[self.exitByAlarmDuration integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readExitByAlarmReportInterval {
    __block BOOL success = NO;
    [MKADInterface ad_readAlarmExitByAlarmReportIntervalWithType:self.alarmType sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.exitByAlarmReportInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configExitByAlarmReportInterval {
    __block BOOL success = NO;
    [MKADInterface ad_configAlarmExitByAlarmReportInterval:[self.exitByAlarmReportInterval integerValue] alarmType:self.alarmType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"AlarmTypeSettingsParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.longPress) || [self.longPress integerValue] < 5 || [self.longPress integerValue] > 15) {
        return NO;
    }
    if (!ValidStr(self.continuousInterval) || [self.continuousInterval integerValue] < 1 || [self.continuousInterval integerValue] > 1440) {
        return NO;
    }
    if (!ValidStr(self.exitByReportCount) || [self.exitByReportCount integerValue] < 1 || [self.exitByReportCount integerValue] > 255) {
        return NO;
    }
    if (!ValidStr(self.exitByReportInterval) || [self.exitByReportInterval integerValue] < 10 || [self.exitByReportInterval integerValue] > 600) {
        return NO;
    }
    if (!ValidStr(self.exitByAlarmDuration) || [self.exitByAlarmDuration integerValue] < 10 || [self.exitByAlarmDuration integerValue] > 65535) {
        return NO;
    }
    if (!ValidStr(self.exitByAlarmReportInterval) || [self.exitByAlarmReportInterval integerValue] < 10 || [self.exitByAlarmReportInterval integerValue] > 600) {
        return NO;
    }
    
    return YES;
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
        _readQueue = dispatch_queue_create("AlarmTypeSettingsQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
