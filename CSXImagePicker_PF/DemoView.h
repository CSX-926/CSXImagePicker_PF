//
//  DemoView.h
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/16.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "ImagesCollectionView.h"

NS_ASSUME_NONNULL_BEGIN

@interface DemoView : UIView
@property (nonatomic, strong) UIView *topContainerView;
@property (nonatomic, strong) UIButton *closeBtn;
@property (nonatomic, strong) UIButton *chooseAlbumBtn;

@property (nonatomic, strong) ImagesCollectionView *imageCollectionView;

@property (nonatomic, strong) UIView *bottomContainerView;
@property (nonatomic, strong) UIButton *previewBtn;
@property (nonatomic, strong) UIButton *confirmBtn;
@end

NS_ASSUME_NONNULL_END
