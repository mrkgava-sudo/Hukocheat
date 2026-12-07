#import <UIKit/UIKit.h>

@interface SAMIXDemoController : UIViewController
@property (nonatomic, strong) UIView *panel;
@property (nonatomic, strong) UIView *body;
@property (nonatomic, strong) UILabel *status;
@property (nonatomic, copy) NSString *activeTab;
@end

@implementation SAMIXDemoController

- (UIColor *)accent {
    return [UIColor colorWithRed:0.62 green:0.20 blue:1.0 alpha:1.0];
}

- (UIColor *)muted {
    return [UIColor colorWithWhite:0.68 alpha:1.0];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    self.activeTab = @"Home";

    self.panel = [UIView new];
    self.panel.translatesAutoresizingMaskIntoConstraints = NO;
    self.panel.backgroundColor = [UIColor colorWithRed:0.045 green:0.035 blue:0.07 alpha:0.97];
    self.panel.layer.cornerRadius = 18;
    self.panel.layer.borderWidth = 1;
    self.panel.layer.borderColor = [self.accent colorWithAlphaComponent:0.7].CGColor;
    self.panel.layer.shadowColor = self.accent.CGColor;
    self.panel.layer.shadowOpacity = 0.18;
    self.panel.layer.shadowRadius = 16;
    self.panel.layer.shadowOffset = CGSizeZero;
    [self.view addSubview:self.panel];

    UILabel *brand = [UILabel new];
    brand.translatesAutoresizingMaskIntoConstraints = NO;
    brand.text = @"SAMIX & ILYA  MOD";
    brand.textColor = UIColor.whiteColor;
    brand.font = [UIFont systemFontOfSize:17 weight:UIFontWeightBold];
    [self.panel addSubview:brand];

    self.status = [UILabel new];
    self.status.translatesAutoresizingMaskIntoConstraints = NO;
    self.status.text = @"●  READY";
    self.status.textColor = self.accent;
    self.status.font = [UIFont systemFontOfSize:10 weight:UIFontWeightSemibold];
    [self.panel addSubview:self.status];

    UIView *divider = [UIView new];
    divider.translatesAutoresizingMaskIntoConstraints = NO;
    divider.backgroundColor = [UIColor colorWithWhite:1 alpha:0.09];
    [self.panel addSubview:divider];

    self.body = [UIView new];
    self.body.translatesAutoresizingMaskIntoConstraints = NO;
    [self.panel addSubview:self.body];

    [NSLayoutConstraint activateConstraints:@[
        [self.panel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.panel.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [self.panel.widthAnchor constraintEqualToConstant:340],
        [self.panel.heightAnchor constraintEqualToConstant:250],
        [brand.topAnchor constraintEqualToAnchor:self.panel.topAnchor constant:19],
        [brand.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:20],
        [self.status.centerYAnchor constraintEqualToAnchor:brand.centerYAnchor],
        [self.status.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-18],
        [divider.topAnchor constraintEqualToAnchor:brand.bottomAnchor constant:15],
        [divider.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:18],
        [divider.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-18],
        [divider.heightAnchor constraintEqualToConstant:1],
        [self.body.topAnchor constraintEqualToAnchor:divider.bottomAnchor constant:12],
        [self.body.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:16],
        [self.body.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-16],
        [self.body.bottomAnchor constraintEqualToAnchor:self.panel.bottomAnchor constant:-14]
    ]];

    [self showTab:@"Home"];
}

- (UIButton *)tabButton:(NSString *)name {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    [button setTitle:name forState:UIControlStateNormal];
    button.titleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
    BOOL selected = [name isEqualToString:self.activeTab];
    [button setTitleColor:selected ? UIColor.whiteColor : self.muted forState:UIControlStateNormal];
    button.backgroundColor = selected ? [self.accent colorWithAlphaComponent:0.28] : [UIColor colorWithWhite:1 alpha:0.035];
    button.layer.cornerRadius = 9;
    button.layer.borderWidth = selected ? 1 : 0;
    button.layer.borderColor = [self.accent colorWithAlphaComponent:0.65].CGColor;
    [button addTarget:self action:@selector(tabPressed:) forControlEvents:UIControlEventTouchUpInside];
    return button;
}

- (void)showTab:(NSString *)tab {
    self.activeTab = tab;
    [self.body.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];

    NSArray *tabs = @[@"Home", @"Visuals", @"Settings", @"About"];
    UIStackView *tabBar = [UIStackView new];
    tabBar.translatesAutoresizingMaskIntoConstraints = NO;
    tabBar.axis = UILayoutConstraintAxisHorizontal;
    tabBar.spacing = 6;
    tabBar.distribution = UIStackViewDistributionFillEqually;
    [self.body addSubview:tabBar];
    for (NSString *name in tabs) [tabBar addArrangedSubview:[self tabButton:name]];

    UILabel *heading = [UILabel new];
    heading.translatesAutoresizingMaskIntoConstraints = NO;
    heading.textColor = UIColor.whiteColor;
    heading.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    heading.text = tab;
    [self.body addSubview:heading];

    UILabel *detail = [UILabel new];
    detail.translatesAutoresizingMaskIntoConstraints = NO;
    detail.textColor = self.muted;
    detail.font = [UIFont systemFontOfSize:12 weight:UIFontWeightRegular];
    detail.numberOfLines = 2;
    [self.body addSubview:detail];

    [NSLayoutConstraint activateConstraints:@[
        [tabBar.topAnchor constraintEqualToAnchor:self.body.topAnchor],
        [tabBar.leadingAnchor constraintEqualToAnchor:self.body.leadingAnchor],
        [tabBar.trailingAnchor constraintEqualToAnchor:self.body.trailingAnchor],
        [tabBar.heightAnchor constraintEqualToConstant:32],
        [heading.topAnchor constraintEqualToAnchor:tabBar.bottomAnchor constant:20],
        [heading.leadingAnchor constraintEqualToAnchor:self.body.leadingAnchor constant:3],
        [detail.topAnchor constraintEqualToAnchor:heading.bottomAnchor constant:7],
        [detail.leadingAnchor constraintEqualToAnchor:heading.leadingAnchor],
        [detail.trailingAnchor constraintEqualToAnchor:self.body.trailingAnchor constant:-3]
    ]];

    if ([tab isEqualToString:@"Home"]) {
        detail.text = @"Minimal interface  •  Purple edition\nVisual demo is ready.";
    } else if ([tab isEqualToString:@"Visuals"]) {
        detail.text = @"Accent glow and panel style\nare preview-only settings.";
    } else if ([tab isEqualToString:@"Settings"]) {
        detail.text = @"Animations     ON\nCompact layout     ON";
    } else {
        detail.text = @"SAMIX & ILYA MOD\nMade with care.";
    }
}

- (void)tabPressed:(UIButton *)sender {
    [self showTab:sender.currentTitle ?: @"Home"];
}

@end

static UIWindow *SAMIXDemoWindow;

__attribute__((constructor))
static void SAMIXStartVisualDemo(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            UIApplication *app = UIApplication.sharedApplication;
            UIWindowScene *scene = nil;
            for (UIScene *candidate in app.connectedScenes) {
                if ([candidate isKindOfClass:UIWindowScene.class]) {
                    scene = (UIWindowScene *)candidate;
                    break;
                }
            }
            if (!scene) return;
            SAMIXDemoWindow = [[UIWindow alloc] initWithWindowScene:scene];
            SAMIXDemoWindow.frame = scene.screen.bounds;
            SAMIXDemoWindow.windowLevel = UIWindowLevelAlert - 1;
            SAMIXDemoWindow.backgroundColor = UIColor.clearColor;
            SAMIXDemoWindow.rootViewController = [SAMIXDemoController new];
            SAMIXDemoWindow.hidden = NO;
        });
    });
}
