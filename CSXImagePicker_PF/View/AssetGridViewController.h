//
//  AssetGridViewController.h
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/15.
//
//  相册资源的网格布局，显示某个相册的所有图片或者视频

#import <Foundation/Foundation.h>
#import "AlbumModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface AssetGridViewController : UIViewController
@property (nonatomic, strong) AlbumModel *album;

// UICollectionView
//@property (nonatomic, strong)

@end

NS_ASSUME_NONNULL_END
