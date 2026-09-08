//
//  MKADDevEUICell.h
//  MKLoRaWAN-AD_Example
//
//  Created by aa on 2026/9/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKADDevEUICellModel : NSObject

@property (nonatomic, copy)NSString *devEUI;

@end

@interface MKADDevEUICell : MKBaseCell

@property (nonatomic, strong)MKADDevEUICellModel *dataModel;

+ (MKADDevEUICell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
