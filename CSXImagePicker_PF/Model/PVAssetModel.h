//
//  PVAssetModel.h
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/15.
//
// Pictrue 和 Vedio 资源模型，单个资源的模型

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, AssetType){
    AssetTypeImage,
    AssetTypeVedio,
    AssetTypeOther
};

@interface PVAssetModel : NSObject

@property (nonatomic, strong) NSString *loaclIndentifier; // 资源唯一标识
@property (nonatomic, strong) UIImage *thumbnail; // 缩略图
@property (nonatomic, assign) AssetType type;
@property (nonatomic, assign) NSTimeInterval duration; // 视频时长

@end

NS_ASSUME_NONNULL_END
