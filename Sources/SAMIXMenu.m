#import <UIKit/UIKit.h>

@interface SAMIXDemoController : UIViewController
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UIView *panel;
@property (nonatomic, strong) UIView *content;
@end

@implementation SAMIXDemoController

- (UIColor *)purple { return [UIColor colorWithRed:0.66 green:0.16 blue:1.0 alpha:1.0]; }
- (UIColor *)surface { return [UIColor colorWithRed:0.075 green:0.055 blue:0.12 alpha:0.97]; }

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;

    self.panel = [[UIView alloc] initWithFrame:CGRectZero];
    self.panel.backgroundColor = self.surface;
    self.panel.layer.cornerRadius = 22;
    self.panel.layer.borderWidth = 1.2;
    self.panel.layer.borderColor = self.purple.CGColor;
    self.panel.layer.shadowColor = self.purple.CGColor;
    self.panel.layer.shadowOpacity = 0.28;
    self.panel.layer.shadowRadius = 18;
    self.panel.layer.shadowOffset = CGSizeZero;
    self.panel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.panel];

    UILabel *title = [[UILabel alloc] init];
    title.text = @"SAMIX & ILYA MOD";
    title.textColor = UIColor.whiteColor;
    title.font = [UIFont systemFontOfSize:20 weight:UIFontWeightHeavy];
    title.translatesAutoresizingMaskIntoConstraints = NO;
    [self.panel addSubview:title];

    self.statusLabel = [[UILabel alloc] init];
    self.statusLabel.text = @"●  VISUAL DEMO";
    self.statusLabel.textColor = [UIColor colorWithRed:0.78 green:0.55 blue:1 alpha:1];
    self.statusLabel.font = [UIFont systemFontOfSize:10 weight:UIFontWeightSemibold];
    self.statusLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.panel addSubview:self.statusLabel];

    UIView *line = [UIView new];
    line.backgroundColor = [self.purple colorWithAlphaComponent:0.35];
    line.translatesAutoresizingMaskIntoConstraints = NO;
    [self.panel addSubview:line];

    self.content = [UIView new];
    self.content.translatesAutoresizingMaskIntoConstraints = NO;
    [self.panel addSubview:self.content];

    [NSLayoutConstraint activateConstraints:@[
        [self.panel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.panel.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [self.panel.widthAnchor constraintEqualToConstant:330],
        [self.panel.heightAnchor constraintEqualToConstant:390],
        [title.topAnchor constraintEqualToAnchor:self.panel.topAnchor constant:20],
        [title.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:20],
        [self.statusLabel.topAnchor constraintEqualToAnchor:title.bottomAnchor constant:5],
        [self.statusLabel.leadingAnchor constraintEqualToAnchor:title.leadingAnchor],
        [line.topAnchor constraintEqualToAnchor:self.statusLabel.bottomAnchor constant:14],
        [line.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:18],
        [line.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-18],
        [line.heightAnchor constraintEqualToConstant:1],
        [self.content.topAnchor constraintEqualToAnchor:line.bottomAnchor constant:12],
        [self.content.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:16],
        [self.content.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-16],
        [self.content.bottomAnchor constraintEqualToAnchor:self.panel.bottomAnchor constant:-16]
    ]];

    [self showSection:@"Home"];
}

- (UIButton *)button:(NSString *)title action:(SEL)action {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
    [b setTitle:title forState:UIControlStateNormal];
    [b setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    b.titleLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
    b.backgroundColor = [self.purple colorWithAlphaComponent:0.22];
    b.layer.cornerRadius = 10;
    b.layer.borderWidth = 0.7;
    b.layer.borderColor = [self.purple colorWithAlphaComponent:0.65].CGColor;
    [b addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    return b;
}

- (void)showSection:(NSString *)section {
    [self.content.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    NSArray *tabs = @[@"Home", @"Display", @"Layout", @"Settings", @"Presets"];
    UIStackView *tabRow = [[UIStackView alloc] init];
    tabRow.axis = UILayoutConstraintAxisHorizontal;
    tabRow.spacing = 5;
    tabRow.distribution = UIStackViewDistributionFillEqually;
    tabRow.translatesAutoresizingMaskIntoConstraints = NO;
    [self.content addSubview:tabRow];
    for (NSString *tab in tabs) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        [b setTitle:tab forState:UIControlStateNormal];
        [b setTitleColor:[tab isEqualToString:section] ? UIColor.whiteColor : [UIColor colorWithWhite:0.72 alpha:1] forState:UIControlStateNormal];
        b.titleLabel.font = [UIFont systemFontOfSize:9 weight:UIFontWeightBold];
        b.backgroundColor = [tab isEqualToString:section] ? [self.purple colorWithAlphaComponent:0.5] : [UIColor colorWithWhite:1 alpha:0.06];
        b.layer.cornerRadius = 7;
        [b addTarget:self action:@selector(tabTapped:) forControlEvents:UIControlEventTouchUpInside];
        [tabRow addArrangedSubview:b];
    }
    [NSLayoutConstraint activateConstraints:@[
        [tabRow.topAnchor constraintEqualToAnchor:self.content.topAnchor],
        [tabRow.leadingAnchor constraintEqualToAnchor:self.content.leadingAnchor],
        [tabRow.trailingAnchor constraintEqualToAnchor:self.content.trailingAnchor],
        [tabRow.heightAnchor constraintEqualToConstant:34]
    ]];

    UILabel *heading = [[UILabel alloc] init];
    heading.text = section;
    heading.textColor = UIColor.whiteColor;
    heading.font = [UIFont systemFontOfSize:17 weight:UIFontWeightBold];
    heading.translatesAutoresizingMaskIntoConstraints = NO;
    [self.content addSubview:heading];

    UIStackView *rows = [[UIStackView alloc] init];
    rows.axis = UILayoutConstraintAxisVertical;
    rows.spacing = 10;
    rows.translatesAutoresizingMaskIntoConstraints = NO;
    [self.content addSubview:rows];

    NSArray *items = [section isEqualToString:@"Home"] ? @[@"Interface status", @"Animations", @"Compact mode"] :
                      [section isEqualToString:@"Display"] ? @[@"Accent glow", @"Show labels", @"Panel opacity"] :
                      [section isEqualToString:@"Layout"] ? @[@"Draggable panel", @"Rounded corners", @"Large controls"] :
                      [section isEqualToString:@"Settings"] ? @[@"Haptic feedback", @"Remember open tab", @"Demo notifications"] :
                      @[@"Default layout", @"Minimal layout", @"Restore defaults"]];
    for (NSString *item in items) {
        UIStackView *row = [[UIStackView alloc] init];
        row.axis = UILayoutConstraintAxisHorizontal;
        row.alignment = UIStackViewAlignmentCenter;
        UILabel *label = [[UILabel alloc] init];
        label.text = item;
        label.textColor = [UIColor colorWithWhite:0.9 alpha:1];
        label.font = [UIFont systemFontOfSize:13 weight:UIFontWeightMedium];
        UISwitch *toggle = [[UISwitch alloc] init];
        toggle.onTintColor = self.purple;
        toggle.transform = CGAffineTransformMakeScale(0.72, 0.72);
        [toggle addTarget:self action:@selector(demoToggleChanged:) forControlEvents:UIControlEventValueChanged];
        [row addArrangedSubview:label];
        [row addArrangedSubview:toggle];
        [rows addArrangedSubview:row];
    }
    [NSLayoutConstraint activateConstraints:@[
        [heading.topAnchor constraintEqualToAnchor:tabRow.bottomAnchor constant:18],
        [heading.leadingAnchor constraintEqualToAnchor:self.content.leadingAnchor],
        [rows.topAnchor constraintEqualToAnchor:heading.bottomAnchor constant:16],
        [rows.leadingAnchor constraintEqualToAnchor:self.content.leadingAnchor],
        [rows.trailingAnchor constraintEqualToAnchor:self.content.trailingAnchor]
    ]];
}

- (void)tabTapped:(UIButton *)sender { [self showSection:sender.currentTitle ?: @"Home"]; }
- (void)demoToggleChanged:(UISwitch *)sender {
    self.statusLabel.text = sender.isOn ? @"●  PREVIEW OPTION ON" : @"●  VISUAL DEMO";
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
