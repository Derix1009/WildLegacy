#import "ThemeManager.h"

@implementation ThemeManager

+ (instancetype)sharedInstance {
    static ThemeManager *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[ThemeManager alloc] init];
        sharedInstance.currentTheme = AppThemeStyleSkeuomorphic;
    });
    return sharedInstance;
}

- (UIColor *)backgroundColor {
    if (self.currentTheme == AppThemeStyleSkeuomorphic) {
        return [UIColor colorWithRed:0.92 green:0.92 blue:0.94 alpha:1.0];
    } else {
        return [UIColor whiteColor];
    }
}

- (UIColor *)navigationBarColor {
    if (self.currentTheme == AppThemeStyleSkeuomorphic) {
        return [UIColor colorWithRed:0.20 green:0.20 blue:0.22 alpha:1.0];
    } else {
        return [UIColor colorWithRed:0.95 green:0.25 blue:0.45 alpha:1.0];
    }
}

- (UIColor *)primaryButtonColor {
    if (self.currentTheme == AppThemeStyleSkeuomorphic) {
        return [UIColor colorWithRed:0.85 green:0.15 blue:0.25 alpha:1.0];
    } else {
        return [UIColor colorWithRed:0.90 green:0.20 blue:0.40 alpha:1.0];
    }
}

- (UIColor *)textColor {
    if (self.currentTheme == AppThemeStyleSkeuomorphic) {
        return [UIColor colorWithRed:0.20 green:0.20 blue:0.20 alpha:1.0];
    } else {
        return [UIColor colorWithRed:0.10 green:0.10 blue:0.10 alpha:1.0];
    }
}

@end
