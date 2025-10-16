//
//  AlbumListViewController.h
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/15.
//
//  相册的列表布局

#import <Foundation/Foundation.h>
#import "AlbumModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface AlbumListViewController : UIViewController
@property (nonatomic, strong) NSArray<AlbumModel *> *ablums;

@property (nonatomic, strong) UITableView *ablumTableView;
@end

NS_ASSUME_NONNULL_END


/*
    调用 manager 获取相册
    展示列表
 */
