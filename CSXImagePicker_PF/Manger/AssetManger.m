//
//  AssetManger.m
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/15.
//

#import "AssetManger.h"
#import <Photos/Photos.h>
NS_ASSUME_NONNULL_BEGIN

@implementation AssetManger

+ (instancetype) sharedManager{
    AssetManger *manger = [[AssetManger alloc] init];
    
    return manger;
}

- (void)requestAuthorization:(void(^)(BOOL grandet))completion{
    [PHPhotoLibrary requestAuthorization:^(PHAuthorizationStatus status){
        
    }];
}

- (void)loadAlbums:(void (^)(NSArray<AlbumModel *> * _Nonnull))completion{
//    PHAssetCollection fetchCollectionsInCollectionList:<#(nonnull PHCollectionList *)#> options:<#(nullable PHFetchOptions *)#>
}

- (void)loadAssetInAlbums:(AlbumModel *)album comlpetion:(void (^)(NSArray<PVAssetModel *> * _Nonnull))completion{
//    PHAsset fetchAssetsInAssetCollection:<#(nonnull PHAssetCollection *)#> options:<#(nullable PHFetchOptions *)#>
}

@end

NS_ASSUME_NONNULL_END
