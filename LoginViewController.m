#import "LoginViewController.h"
#import "ThemeManager.h"

@interface LoginViewController () {
    UITextField *inputField;
    UIButton *actionButton;
    UILabel *titleLabel;
    BOOL isCodeStep;
}
@end

@implementation LoginViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Вход в WB ID";
    isCodeStep = NO;
    [self setupUI];
}

- (void)setupUI {
    self.view.backgroundColor = [[ThemeManager sharedInstance] backgroundColor];
    
    titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 100, self.view.frame.size.width - 40, 40)];
    titleLabel.text = @"Введите номер телефона";
    titleLabel.font = [UIFont boldSystemFontOfSize:18.0];
    titleLabel.textColor = [[ThemeManager sharedInstance] textColor];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:titleLabel];
    
    inputField = [[UITextField alloc] initWithFrame:CGRectMake(20, 160, self.view.frame.size.width - 40, 44)];
    inputField.borderStyle = UITextBorderStyleRoundedRect;
    inputField.keyboardType = UIKeyboardTypePhonePad;
    inputField.placeholder = @"+7 (999) 000-00-00";
    [self.view addSubview:inputField];
    
    actionButton = [UIButton buttonWithType:UIButtonTypeCustom];
    actionButton.frame = CGRectMake(20, 220, self.view.frame.size.width - 40, 44);
    [actionButton setTitle:@"Получить код" forState:UIControlStateNormal];
    [actionButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    actionButton.backgroundColor = [[ThemeManager sharedInstance] primaryButtonColor];
    actionButton.layer.cornerRadius = 8.0f;
    [actionButton addTarget:self action:@selector(actionButtonTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:actionButton];
}

- (void)actionButtonTapped {
    if (!isCodeStep) {
        if (inputField.text.length < 10) {
            UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Ошибка" message:@"Введите корректный номер" delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil];
            [alert show];
            return;
        }
        isCodeStep = YES;
        titleLabel.text = @"Введите код из SMS";
        inputField.text = @"";
        inputField.keyboardType = UIKeyboardTypeNumberPad;
        inputField.placeholder = @"1234";
        [actionButton setTitle:@"Подтвердить" forState:UIControlStateNormal];
    } else {
        if (inputField.text.length < 4) {
            UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Ошибка" message:@"Введите полный код" delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil];
            [alert show];
            return;
        }
        [self dismissViewControllerAnimated:YES completion:nil];
    }
}

@end
