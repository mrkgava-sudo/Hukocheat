#import <UIKit/UIKit.h>

@interface SAMIXDemoController : UIViewController
@property (nonatomic, strong) UIView *panel;
@property (nonatomic, strong) UIView *content;
@property (nonatomic, strong) UILabel *sectionTitle;
@property (nonatomic, strong) UILabel *sectionDetail;
@property (nonatomic, copy) NSString *activeTab;
@end

@implementation SAMIXDemoController

- (UIColor *)accent { return [UIColor colorWithRed:0.62 green:0.20 blue:1 alpha:1]; }
- (UIColor *)muted { return [UIColor colorWithWhite:0.68 alpha:1]; }

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    self.activeTab = @"Home";

    self.panel = [UIView new];
    self.panel.translatesAutoresizingMaskIntoConstraints = NO;
    self.panel.backgroundColor = [UIColor colorWithRed:0.035 green:0.03 blue:0.055 alpha:0.97];
    self.panel.layer.cornerRadius = 20;
    self.panel.layer.borderWidth = 1;
    self.panel.layer.borderColor = [self.accent colorWithAlphaComponent:0.85].CGColor;
    self.panel.layer.shadowColor = self.accent.CGColor;
    self.panel.layer.shadowOpacity = 0.22;
    self.panel.layer.shadowRadius = 18;
    self.panel.layer.shadowOffset = CGSizeZero;
    [self.view addSubview:self.panel];

    UILabel *brand = [UILabel new];
    brand.translatesAutoresizingMaskIntoConstraints = NO;
    brand.text = @"SAMIX & ILYA MOD";
    brand.textColor = UIColor.whiteColor;
    brand.font = [UIFont systemFontOfSize:18 weight:UIFontWeightBold];
    [self.panel addSubview:brand];

    UILabel *status = [UILabel new];
    status.translatesAutoresizingMaskIntoConstraints = NO;
    status.text = @"●  READY";
    status.textColor = self.accent;
    status.font = [UIFont systemFontOfSize:10 weight:UIFontWeightSemibold];
    [self.panel addSubview:status];

    UIButton *close = [UIButton buttonWithType:UIButtonTypeSystem];
    close.translatesAutoresizingMaskIntoConstraints = NO;
    [close setTitle:@"×" forState:UIControlStateNormal];
    [close setTitleColor:self.muted forState:UIControlStateNormal];
    close.titleLabel.font = [UIFont systemFontOfSize:25 weight:UIFontWeightLight];
    close.backgroundColor = [UIColor colorWithWhite:1 alpha:0.05];
    close.layer.cornerRadius = 10;
    [close addTarget:self action:@selector(closePanel) forControlEvents:UIControlEventTouchUpInside];
    [self.panel addSubview:close];

    UIView *headerLine = [UIView new];
    headerLine.translatesAutoresizingMaskIntoConstraints = NO;
    headerLine.backgroundColor = [UIColor colorWithWhite:1 alpha:0.09];
    [self.panel addSubview:headerLine];

    UIView *sidebar = [UIView new];
    sidebar.translatesAutoresizingMaskIntoConstraints = NO;
    [self.panel addSubview:sidebar];

    UIView *sideLine = [UIView new];
    sideLine.translatesAutoresizingMaskIntoConstraints = NO;
    sideLine.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
    [self.panel addSubview:sideLine];

    self.content = [UIView new];
    self.content.translatesAutoresizingMaskIntoConstraints = NO;
    [self.panel addSubview:self.content];

    NSArray *names = @[@"Home", @"Visuals", @"Settings", @"About"];
    NSArray *symbols = @[@"⌂", @"◉", @"⚙", @"ⓘ"];
    for (NSInteger i = 0; i < names.count; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        b.translatesAutoresizingMaskIntoConstraints = NO;
        [b setTitle:[NSString stringWithFormat:@"%@    %@", symbols[i], names[i]] forState:UIControlStateNormal];
        b.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        b.titleEdgeInsets = UIEdgeInsetsMake(0, 13, 0, 0);
        b.titleLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
        [b setTitleColor:i == 0 ? UIColor.whiteColor : self.muted forState:UIControlStateNormal];
        b.backgroundColor = i == 0 ? [self.accent colorWithAlphaComponent:0.28] : UIColor.clearColor;
        b.layer.cornerRadius = 10;
        b.tag = i;
        [b addTarget:self action:@selector(sidebarPressed:) forControlEvents:UIControlEventTouchUpInside];
        [sidebar addSubview:b];
        [NSLayoutConstraint activateConstraints:@[
            [b.leadingAnchor constraintEqualToAnchor:sidebar.leadingAnchor],
            [b.trailingAnchor constraintEqualToAnchor:sidebar.trailingAnchor],
            [b.topAnchor constraintEqualToAnchor:sidebar.topAnchor constant:i * 48],
            [b.heightAnchor constraintEqualToConstant:39]
        ]];
    }

    [NSLayoutConstraint activateConstraints:@[
        [self.panel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.panel.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [self.panel.widthAnchor constraintEqualToConstant:520],
        [self.panel.heightAnchor constraintEqualToConstant:310],
        [brand.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:22],
        [brand.topAnchor constraintEqualToAnchor:self.panel.topAnchor constant:19],
        [status.centerYAnchor constraintEqualToAnchor:brand.centerYAnchor],
        [status.trailingAnchor constraintEqualToAnchor:close.leadingAnchor constant:-18],
        [close.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-16],
        [close.topAnchor constraintEqualToAnchor:self.panel.topAnchor constant:12],
        [close.widthAnchor constraintEqualToConstant:34],
        [close.heightAnchor constraintEqualToConstant:34],
        [headerLine.topAnchor constraintEqualToAnchor:brand.bottomAnchor constant:17],
        [headerLine.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:18],
        [headerLine.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-18],
        [headerLine.heightAnchor constraintEqualToConstant:1],
        [sidebar.topAnchor constraintEqualToAnchor:headerLine.bottomAnchor constant:16],
        [sidebar.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:16],
        [sidebar.widthAnchor constraintEqualToConstant:130],
        [sidebar.bottomAnchor constraintEqualToAnchor:self.panel.bottomAnchor constant:-16],
        [sideLine.topAnchor constraintEqualToAnchor:headerLine.bottomAnchor constant:15],
        [sideLine.bottomAnchor constraintEqualToAnchor:self.panel.bottomAnchor constant:-15],
        [sideLine.leadingAnchor constraintEqualToAnchor:sidebar.trailingAnchor constant:12],
        [sideLine.widthAnchor constraintEqualToConstant:1],
        [self.content.topAnchor constraintEqualToAnchor:headerLine.bottomAnchor constant:16],
        [self.content.leadingAnchor constraintEqualToAnchor:sideLine.trailingAnchor constant:18],
        [self.content.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-20],
        [self.content.bottomAnchor constraintEqualToAnchor:self.panel.bottomAnchor constant:-16]
    ]];

    [self showTab:@"Home"];
}

- (void)showTab:(NSString *)tab {
    self.activeTab = tab;
    [self.content.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];

    if ([tab isEqualToString:@"Home"]) {
        UILabel *mark = [UILabel new];
        mark.translatesAutoresizingMaskIntoConstraints = NO;
        mark.text = @"♛";
        mark.textColor = self.accent;
        mark.font = [UIFont systemFontOfSize:56 weight:UIFontWeightLight];
        mark.textAlignment = NSTextAlignmentCenter;
        [self.content addSubview:mark];

        UILabel *name = [UILabel new];
        name.translatesAutoresizingMaskIntoConstraints = NO;
        name.text = @"SAMIX & ILYA MOD";
        name.textColor = UIColor.whiteColor;
        name.font = [UIFont systemFontOfSize:23 weight:UIFontWeightHeavy];
        name.textAlignment = NSTextAlignmentCenter;
        [self.content addSubview:name];

        UILabel *tag = [UILabel new];
        tag.translatesAutoresizingMaskIntoConstraints = NO;
        tag.text = @"Made with ♥";
        tag.textColor = self.muted;
        tag.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
        tag.textAlignment = NSTextAlignmentCenter;
        [self.content addSubview:tag];

        [NSLayoutConstraint activateConstraints:@[
            [mark.centerXAnchor constraintEqualToAnchor:self.content.centerXAnchor],
            [mark.centerYAnchor constraintEqualToAnchor:self.content.centerYAnchor constant:-36],
            [name.topAnchor constraintEqualToAnchor:mark.bottomAnchor constant:4],
            [name.centerXAnchor constraintEqualToAnchor:self.content.centerXAnchor],
            [tag.topAnchor constraintEqualToAnchor:name.bottomAnchor constant:10],
            [tag.centerXAnchor constraintEqualToAnchor:self.content.centerXAnchor]
        ]];
    } else {
        UILabel *heading = [UILabel new];
        heading.translatesAutoresizingMaskIntoConstraints = NO;
        heading.text = tab;
        heading.textColor = UIColor.whiteColor;
        heading.font = [UIFont systemFontOfSize:20 weight:UIFontWeightBold];
        [self.content addSubview:heading];

        UILabel *detail = [UILabel new];
        detail.translatesAutoresizingMaskIntoConstraints = NO;
        detail.textColor = self.muted;
        detail.font = [UIFont systemFontOfSize:13 weight:UIFontWeightRegular];
        detail.numberOfLines = 2;
        detail.text = [tab isEqualToString:@"Visuals"] ? @"Interface appearance preview." :
                      [tab isEqualToString:@"Settings"] ? @"Simple menu preferences." :
                      @"SAMIX & ILYA MOD  •  Visual demo";
        [self.content addSubview:detail];
        [NSLayoutConstraint activateConstraints:@[
            [heading.topAnchor constraintEqualToAnchor:self.content.topAnchor constant:20],
            [heading.leadingAnchor constraintEqualToAnchor:self.content.leadingAnchor constant:8],
            [detail.topAnchor constraintEqualToAnchor:heading.bottomAnchor constant:10],
            [detail.leadingAnchor constraintEqualToAnchor:heading.leadingAnchor]
        ]];
    }
}

- (void)sidebarPressed:(UIButton *)sender {
    NSArray *names = @[@"Home", @"Visuals", @"Settings", @"About"];
    NSString *tab = names[sender.tag];
    for (UIView *view in sender.superview.subviews) {
        if ([view isKindOfClass:UIButton.class]) {
            UIButton *b = (UIButton *)view;
            BOOL selected = b == sender;
            b.backgroundColor = selected ? [self.accent colorWithAlphaComponent:0.28] : UIColor.clearColor;
            [b setTitleColor:selected ? UIColor.whiteColor : self.muted forState:UIControlStateNormal];
        }
    }
    [self showTab:tab];
}

- (void)closePanel {
    self.view.window.hidden = YES;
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
                if ([candidate isKindOfClass:UIWindowScene.class]) { scene = (UIWindowScene *)candidate; break; }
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
