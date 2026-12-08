#import <UIKit/UIKit.h>

@interface ThemeManager : NSObject

typedef NS_ENUM(NSInteger, AppThemeStyle) {
    AppThemeStyleSkeuomorphic,
    AppThemeStyleModern
};

@property (nonatomic, assign) AppThemeStyle currentTheme;

+ (instancetype)sharedInstance;
- (UIColor *)backgroundColor;
- (UIColor *)navigationBarColor;
- (UIColor *)primaryButtonColor;
- (UIColor *)textColor;

@end
