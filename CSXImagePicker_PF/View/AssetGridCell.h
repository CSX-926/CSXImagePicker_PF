//
//  AssetGridCell.h
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/15.
//
//  缩略图的 cell，展示

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "PVAssetModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface AssetGridCell : UICollectionViewCell

- (void)configWithModel:(PVAssetModel *)model;
@end

NS_ASSUME_NONNULL_END
