//
//  MKADAlarmTypeSettingsV107Model.h
//  MKLoRaWAN-AD_Example
//
//  Created by aa on 2026/6/13.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKADAlarmTypeSettingsV107Model : NSObject

@property (nonatomic, assign)BOOL isOn;

/// 0:No    1:Normal    2:Alarm
@property (nonatomic, assign)NSInteger triggerType;

@property (nonatomic, assign)BOOL exitAlarmByButton;

@property (nonatomic, copy)NSString *longPress;

/// 0:Continuous alarm 1:Exit by report count 2:Exit by alarm duration
@property (nonatomic, assign)NSInteger logic;

@property (nonatomic, copy)NSString *continuousInterval;

@property (nonatomic, copy)NSString *exitByReportCount;

@property (nonatomic, copy)NSString *exitByReportInterval;

@property (nonatomic, copy)NSString *exitByAlarmDuration;

@property (nonatomic, copy)NSString *exitByAlarmReportInterval;


- (instancetype)initWithAlarmType:(NSInteger)alarmType;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
