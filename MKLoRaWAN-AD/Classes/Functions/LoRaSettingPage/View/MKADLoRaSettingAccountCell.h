//
//  MKADLoRaSettingAccountCell.h
//  MKLoRaWAN-AD_Example
//
//  Created by aa on 2026/9/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKADLoRaSettingAccountCellModel : NSObject

@property (nonatomic, copy)NSString *account;

@end

@protocol MKADLoRaSettingAccountCellDelegate <NSObject>

- (void)ad_loRaSettingAccountCell_logoutBtnPressed;

@end

@interface MKADLoRaSettingAccountCell : MKBaseCell

@property (nonatomic, strong)MKADLoRaSettingAccountCellModel *dataModel;

@property (nonatomic, weak)id <MKADLoRaSettingAccountCellDelegate>delegate;

+ (MKADLoRaSettingAccountCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
