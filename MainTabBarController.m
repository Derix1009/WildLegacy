#import "MainTabBarController.h"
#import "ThemeManager.h"

@implementation MainTabBarController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // 1. Главная (Домик)
    UIViewController *homeVC = [[UIViewController alloc] init];
    homeVC.title = @"Главная";
    homeVC.view.backgroundColor = [[ThemeManager sharedInstance] backgroundColor];
    UINavigationController *homeNav = [[UINavigationController alloc] initWithRootViewController:homeVC];
    homeNav.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"Главная" image:nil tag:0];
    
    // 2. Корзина
    UIViewController *cartVC = [[UIViewController alloc] init];
    cartVC.title = @"Корзина";
    cartVC.view.backgroundColor = [[ThemeManager sharedInstance] backgroundColor];
    UINavigationController *cartNav = [[UINavigationController alloc] initWithRootViewController:cartVC];
    cartNav.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"Корзина" image:nil tag:1];
    
    // 3. Профиль
    UIViewController *profileVC = [[UIViewController alloc] init];
    profileVC.title = @"Профиль";
    profileVC.view.backgroundColor = [[ThemeManager sharedInstance] backgroundColor];
    UINavigationController *profileNav = [[UINavigationController alloc] initWithRootViewController:profileVC];
    profileNav.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"Профиль" image:nil tag:2];
    
    self.viewControllers = @[homeNav, cartNav, profileNav];
}

@end
