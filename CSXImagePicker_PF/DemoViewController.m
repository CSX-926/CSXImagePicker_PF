//
//  DemoViewController.m
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/15.
//
//  相册展示的功能页的控制器，职责是：管理数据；处理选中，预览，确认的逻辑；和外部模块进行通信
//  也就是尽量别让这个控制器处理布局

#import "DemoViewController.h"
#import "DemoView.h"

NS_ASSUME_NONNULL_BEGIN

@interface DemoViewController()

@property (nonatomic, strong) DemoView *demoView;

@end

@implementation DemoViewController

- (void)viewDidLoad{
    [super viewDidLoad];
    
    self.demoView = [[DemoView alloc] initWithFrame:self.view.bounds];
    [self.view addSubview:self.demoView];
    
    [self loadAddTarget];
}

- (void)loadAddTarget{
    [self.demoView.closeBtn addTarget:self action:@selector(closeBtnClicked) forControlEvents:UIControlEventTouchUpInside];
    
    [self.demoView.chooseAlbumBtn addTarget:self action:@selector(chooseAlbumBtnClicked) forControlEvents:UIControlEventTouchUpInside];
    
    [self.demoView.previewBtn addTarget:self action:@selector(previewBtnClicked) forControlEvents:UIControlEventTouchUpInside];
    
    [self.demoView.confirmBtn addTarget:self action:@selector(confirmBtnClicked) forControlEvents:UIControlEventTouchUpInside];
}

// 消息按钮点击执行
- (void)closeBtnClicked{
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)chooseAlbumBtnClicked{
    // 加载相册列表数据和显示
}

- (void)previewBtnClicked{
    // 预览 后续版本的
}

- (void)confirmBtnClicked{
    // 确定然后上传 后续版本的
}


@end

NS_ASSUME_NONNULL_END
