//
//  ViewController.m
//  CSXImagePicker_PF
//
//  Created by chensixin on 2025/10/15.
//

#import "ViewController.h"
#import "DemoViewController.h"

@interface ViewController ()
@property (nonatomic, strong) UIButton *albumButton;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"首页";
    self.view.backgroundColor = [UIColor blackColor];
    
    self.albumButton = [UIButton buttonWithType:UIButtonTypeCustom];
    self.albumButton.frame = CGRectMake(20, 100, 100, 50);
    [self.albumButton setTitle:@"相册" forState:UIControlStateNormal];
    [self.albumButton addTarget:self action:@selector(albumButtonClicked) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.albumButton];
    
}

- (void)albumButtonClicked{
    DemoViewController *demoVC = [[DemoViewController alloc] init];
    [self presentViewController:demoVC animated:YES completion:nil];
    
//    demoVC.title = @"this is album";
//    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:demoVC];
//    [self presentViewController:nav animated:YES completion:nil];
    
}


@end
