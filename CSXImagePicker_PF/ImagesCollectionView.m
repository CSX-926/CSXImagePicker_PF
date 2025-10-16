//
//  ImagesCollectionView.m
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/16.
//

#import "ImagesCollectionView.h"

NS_ASSUME_NONNULL_BEGIN

@interface ImagesCollectionView()

@property (nonatomic, strong) UICollectionViewFlowLayout *layout;
@end



@implementation ImagesCollectionView

- (instancetype)initWithFrame:(CGRect)frame
{
    [self setupLayout];
    
    self = [super initWithFrame:frame collectionViewLayout:self.layout];
    if (self) {
        
    }
    return self;
}

- (void)setupLayout{
    self.layout = [[UICollectionViewFlowLayout alloc] init];
    self.layout.scrollDirection = UICollectionViewScrollDirectionVertical;
}


@end

NS_ASSUME_NONNULL_END
