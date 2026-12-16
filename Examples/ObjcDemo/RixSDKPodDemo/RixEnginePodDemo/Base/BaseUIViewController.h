#import <UIKit/UIKit.h>

@interface BaseUIViewController : UIViewController

- (UIButton *)createButtonWithTitle:(NSString *)title action:(SEL)action;
- (void)styleButton:(UIButton *)button;
- (UILabel *)createLabel;
- (void)clearSubView:(UIView *)containerView;

@end
