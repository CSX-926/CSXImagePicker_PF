//
//  DemoView.m
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/16.
//
//  展示的相册的基础 View

#import "DemoView.h"

NS_ASSUME_NONNULL_BEGIN

@interface DemoView()

@end




@implementation DemoView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor orangeColor];
        [self setupLayout];
        [self setupTopLayout];
        [self setupBottonLayout];
    }
    return self;
}

#pragma mark - Layout

- (void)setupLayout{
    
    UIStackView *stackView = [[UIStackView alloc] initWithArrangedSubviews:@[
        self.topContainerView,
        self.imageCollectionView,
        self.bottomContainerView
    ]];
    
    stackView.axis = UILayoutConstraintAxisVertical;
    stackView.alignment = UIStackViewAlignmentFill;
    stackView.distribution = UIStackViewDistributionFill;
    stackView.spacing = 4;
    [self addSubview:stackView];
    
    stackView.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [stackView.topAnchor constraintEqualToAnchor:self.safeAreaLayoutGuide.topAnchor constant:5],
        [stackView.leadingAnchor constraintEqualToAnchor:self.leadingAnchor],
        [stackView.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
        [stackView.bottomAnchor constraintEqualToAnchor:self.safeAreaLayoutGuide.bottomAnchor constant:-50]
    ]];
}

- (void)setupTopLayout{
    
    [self.topContainerView addSubview:self.closeBtn];
    [self.topContainerView addSubview:self.chooseAlbumBtn];
    
    self.closeBtn.translatesAutoresizingMaskIntoConstraints = NO;
    self.chooseAlbumBtn.translatesAutoresizingMaskIntoConstraints = NO;
    
    // 按钮的大小和位置布局
    // 关闭按钮在左边 相册按钮在中间 居中显示
    [NSLayoutConstraint activateConstraints:@[
        [self.closeBtn.heightAnchor constraintEqualToConstant:40],
        [self.closeBtn.widthAnchor constraintEqualToConstant:40],
        [self.closeBtn.leadingAnchor constraintEqualToAnchor:self.topContainerView.leadingAnchor constant:8],
        [self.closeBtn.centerYAnchor constraintEqualToAnchor:self.topContainerView.centerYAnchor],
        
        [self.chooseAlbumBtn.heightAnchor constraintEqualToConstant:40],
        [self.chooseAlbumBtn.widthAnchor constraintEqualToConstant:60],
        [self.chooseAlbumBtn.centerYAnchor constraintEqualToAnchor:self.topContainerView.centerYAnchor],
        [self.chooseAlbumBtn.centerXAnchor constraintEqualToAnchor:self.topContainerView.centerXAnchor]
    ]];
}


- (void)setupBottonLayout{
    
    [self.bottomContainerView addSubview:self.previewBtn];
    [self.bottomContainerView addSubview:self.confirmBtn];
    
    self.previewBtn.translatesAutoresizingMaskIntoConstraints = NO;
    self.confirmBtn.translatesAutoresizingMaskIntoConstraints = NO;
    
    // 下面两个 btn 的大小和位置，均分两侧
    [NSLayoutConstraint activateConstraints:@[
        [self.previewBtn.heightAnchor constraintEqualToConstant:40],
        [self.previewBtn.widthAnchor constraintEqualToConstant:60],
        [self.previewBtn.leadingAnchor constraintEqualToAnchor:self.bottomContainerView.leadingAnchor constant:8],
        [self.previewBtn.centerYAnchor constraintEqualToAnchor:self.bottomContainerView.centerYAnchor],
        
        [self.confirmBtn.heightAnchor constraintEqualToConstant:40],
        [self.confirmBtn.widthAnchor constraintEqualToConstant:60],
        [self.confirmBtn.trailingAnchor constraintEqualToAnchor:self.bottomContainerView.trailingAnchor constant:-8],
        [self.confirmBtn.centerYAnchor constraintEqualToAnchor:self.bottomContainerView.centerYAnchor]
    ]];
}


#pragma mark - lazyLoad

- (UIView *)topContainerView{
    if(!_topContainerView){
        _topContainerView = [[UIView alloc] init];
        [_topContainerView.heightAnchor constraintEqualToConstant:50].active = YES;
        
    }
    return _topContainerView;
}

- (UIButton *)closeBtn{
    if(!_closeBtn){
        _closeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_closeBtn setTitle:@"取消" forState:UIControlStateNormal];
    }
    return _closeBtn;
}

- (UIButton *)chooseAlbumBtn{
    if(!_chooseAlbumBtn){
        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
        [btn setTitle:@"相册" forState:UIControlStateNormal];
        _chooseAlbumBtn = btn;
    }
    return _chooseAlbumBtn;
}

- (ImagesCollectionView *)imageCollectionView{
    if(!_imageCollectionView){
        _imageCollectionView = [[ImagesCollectionView alloc] initWithFrame:CGRectMake(self.bounds.origin.x,
                                                                                      self.bounds.origin.y + 50,
                                                                                      self.bounds.size.width,
                                                                                      self.bounds.size.height - 100)];
        _imageCollectionView.backgroundColor = [UIColor systemBackgroundColor];
    }
    return _imageCollectionView;
}

- (UIView *)bottomContainerView{
    if(!_bottomContainerView){
        _bottomContainerView = [[UIView alloc] init];
        [_bottomContainerView.heightAnchor constraintEqualToConstant:50].active = YES;
    }
    return _bottomContainerView;
}

- (UIButton *)previewBtn{
    if(!_previewBtn){
        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
        [btn setTitle:@"预览" forState:UIControlStateNormal];
        _previewBtn = btn;
    }
    return _previewBtn;
}

- (UIButton *)confirmBtn{
    if(!_confirmBtn){
        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
        [btn setTitle:@"确定" forState:UIControlStateNormal];
        _confirmBtn = btn;
    }
    return _confirmBtn;
}
@end

NS_ASSUME_NONNULL_END
