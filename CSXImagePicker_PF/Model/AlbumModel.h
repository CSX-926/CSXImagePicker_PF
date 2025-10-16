//
//  AlbumModel.h
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/15.
//
// 单个相册资源模型

#import <Foundation/Foundation.h>
#import "PVAssetModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface AlbumModel : NSObject

@property (nonatomic, strong) NSArray<PVAssetModel *>* PVAssets; // 相册资源数组
@property (nonatomic, strong) NSString *albumName; // 相册的名字
@property (nonatomic, assign) NSInteger count; // 相册内图片视频资源的数量
@property (nonatomic, strong) NSString *loaclIndentifer; // 相册的标识


@end

NS_ASSUME_NONNULL_END
