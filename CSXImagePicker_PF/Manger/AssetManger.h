//
//  AssetManger.h
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/15.
//
//  管理相册资源的访问，资源的加载
//  请求系统的权限
//  获取相册列表和资源
//  实现资源转模型

#import <Foundation/Foundation.h>
#import "AlbumModel.h"
#import "PVAssetModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface AssetManger : NSObject
// 创建实例
+ (instancetype)sharedManager;

- (void)requestAuthorization:(void(^)(BOOL grandet))completion; // 请求权限
- (void)loadAlbums:(void(^)(NSArray<AlbumModel *> *albums))completion; // 加载相册列表
- (void)loadAssetInAlbums:(AlbumModel *)album comlpetion:(void(^)(NSArray<PVAssetModel *>* assets))completion; // 加载制定相册的资源


@end

NS_ASSUME_NONNULL_END



/*
 requestAuthorization 调用方式
 [[AssetManager sharedManager] requestAuthorization:^(BOOL granted) {
     if (granted) {
         // 有权限 -> 加载相册
     } else {
         // 没权限 -> 弹提示
     }
 }];
 */
