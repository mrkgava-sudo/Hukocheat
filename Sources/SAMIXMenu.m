#import <UIKit/UIKit.h>

@interface SAMIXDemoController : UIViewController
@property(nonatomic,strong) UIView *panel;
@property(nonatomic,strong) UIView *content;
@property(nonatomic,strong) NSMutableDictionary *prefs;
@property(nonatomic,strong) NSMutableArray *navButtons;
@property(nonatomic,copy) NSString *activeTab;
@property(nonatomic) NSInteger accentIndex;
@end

@implementation SAMIXDemoController

- (NSArray *)accents {
    return @[
        [UIColor colorWithRed:0.71 green:0.0 blue:1 alpha:1],
        [UIColor colorWithRed:0.15 green:0.65 blue:1 alpha:1],
        [UIColor colorWithRed:0.10 green:0.82 blue:0.58 alpha:1],
        [UIColor colorWithRed:1 green:0.32 blue:0.55 alpha:1]
    ];
}
- (UIColor *)accent { return [self accents][self.accentIndex % [self accents].count]; }
- (UIColor *)muted { return [UIColor colorWithWhite:0.70 alpha:1]; }
- (UIColor *)cardColor { return [UIColor colorWithRed:0.075 green:0.055 blue:0.11 alpha:0.98]; }

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    self.prefs = [[[NSUserDefaults standardUserDefaults] dictionaryForKey:@"SAMIXPrefs"] mutableCopy] ?: [@{@"animations":@YES, @"blur":@YES, @"watermark":@YES, @"sounds":@NO, @"opacity":@0.92, @"style":@"Modern"} mutableCopy];
    self.accentIndex = [[[NSUserDefaults standardUserDefaults] objectForKey:@"SAMIXAccent"] integerValue];
    self.navButtons = [NSMutableArray array];
    self.activeTab = @"Главная";
    [self buildShell];
    [self showTab:self.activeTab];
}

- (void)savePrefs {
    [[NSUserDefaults standardUserDefaults] setObject:self.prefs forKey:@"SAMIXPrefs"];
    [[NSUserDefaults standardUserDefaults] setInteger:self.accentIndex forKey:@"SAMIXAccent"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

- (UILabel *)label:(NSString *)text size:(CGFloat)size weight:(UIFontWeight)weight color:(UIColor *)color {
    UILabel *l = [UILabel new];
    l.text = text; l.textColor = color;
    l.font = [UIFont systemFontOfSize:size weight:weight];
    l.numberOfLines = 0;
    return l;
}

- (UIView *)card:(NSString *)title icon:(NSString *)icon {
    UIView *v = [UIView new];
    v.backgroundColor = self.cardColor;
    v.layer.cornerRadius = 13;
    v.layer.borderWidth = 1;
    v.layer.borderColor = [self.accent colorWithAlphaComponent:0.23].CGColor;
    UILabel *h = [self label:[NSString stringWithFormat:@"%@   %@",icon,title] size:14 weight:UIFontWeightBold color:UIColor.whiteColor];
    h.translatesAutoresizingMaskIntoConstraints = NO;
    [v addSubview:h];
    UIView *line = [UIView new]; line.translatesAutoresizingMaskIntoConstraints = NO;
    line.backgroundColor = [UIColor colorWithWhite:1 alpha:0.09];
    [v addSubview:line];
    [NSLayoutConstraint activateConstraints:@[
        [h.topAnchor constraintEqualToAnchor:v.topAnchor constant:12],
        [h.leadingAnchor constraintEqualToAnchor:v.leadingAnchor constant:14],
        [h.trailingAnchor constraintEqualToAnchor:v.trailingAnchor constant:-12],
        [line.topAnchor constraintEqualToAnchor:h.bottomAnchor constant:9],
        [line.leadingAnchor constraintEqualToAnchor:v.leadingAnchor constant:12],
        [line.trailingAnchor constraintEqualToAnchor:v.trailingAnchor constant:-12],
        [line.heightAnchor constraintEqualToConstant:1]
    ]];
    return v;
}

- (void)buildShell {
    self.panel = [UIView new];
    self.panel.translatesAutoresizingMaskIntoConstraints = NO;
    self.panel.backgroundColor = [UIColor colorWithRed:0.025 green:0.018 blue:0.045 alpha:0.97];
    self.panel.layer.cornerRadius = 19;
    self.panel.layer.borderWidth = 1.2;
    self.panel.layer.borderColor = self.accent.CGColor;
    self.panel.layer.shadowColor = self.accent.CGColor;
    self.panel.layer.shadowOpacity = 0.26;
    self.panel.layer.shadowRadius = 18;
    self.panel.layer.shadowOffset = CGSizeZero;
    [self.view addSubview:self.panel];

    UILabel *crown = [self label:@"♛" size:40 weight:UIFontWeightLight color:self.accent];
    crown.translatesAutoresizingMaskIntoConstraints = NO;
    UILabel *brand = [self label:@"SAMIX & ILYA MOD" size:19 weight:UIFontWeightHeavy color:UIColor.whiteColor];
    brand.translatesAutoresizingMaskIntoConstraints = NO;
    UILabel *version = [self label:@"Premium Edition  v1.0" size:10 weight:UIFontWeightMedium color:self.muted];
    version.translatesAutoresizingMaskIntoConstraints = NO;
    UILabel *status = [self label:@"●  Status: Ready" size:11 weight:UIFontWeightSemibold color:self.accent];
    status.translatesAutoresizingMaskIntoConstraints = NO;
    UIButton *close = [UIButton buttonWithType:UIButtonTypeSystem];
    close.translatesAutoresizingMaskIntoConstraints = NO;
    [close setTitle:@"×" forState:UIControlStateNormal];
    [close setTitleColor:self.accent forState:UIControlStateNormal];
    close.titleLabel.font = [UIFont systemFontOfSize:25 weight:UIFontWeightLight];
    [close addTarget:self action:@selector(closePanel) forControlEvents:UIControlEventTouchUpInside];

    UIView *headerLine = [UIView new]; headerLine.translatesAutoresizingMaskIntoConstraints = NO;
    headerLine.backgroundColor = [UIColor colorWithWhite:1 alpha:0.1];
    UIView *sidebar = [UIView new]; sidebar.translatesAutoresizingMaskIntoConstraints = NO;
    UIView *sideLine = [UIView new]; sideLine.translatesAutoresizingMaskIntoConstraints = NO;
    sideLine.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
    self.content = [UIView new]; self.content.translatesAutoresizingMaskIntoConstraints = NO;

    [self.panel addSubview:crown]; [self.panel addSubview:brand]; [self.panel addSubview:version];
    [self.panel addSubview:status]; [self.panel addSubview:close];
    [self.panel addSubview:headerLine]; [self.panel addSubview:sidebar];
    [self.panel addSubview:sideLine]; [self.panel addSubview:self.content];

    NSArray *names = @[@"Главная", @"Внешний вид", @"Настройки", @"Конфиги", @"О проекте"];
    NSArray *icons = @[@"⌂", @"✿", @"⚙", @"▣", @"ⓘ"];
    for (NSInteger i=0; i<names.count; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        b.translatesAutoresizingMaskIntoConstraints = NO;
        [b setTitle:[NSString stringWithFormat:@"%@    %@",icons[i],names[i]] forState:UIControlStateNormal];
        b.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        b.titleEdgeInsets = UIEdgeInsetsMake(0,10,0,0);
        b.titleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
        [b setTitleColor:i==0 ? UIColor.whiteColor : self.muted forState:UIControlStateNormal];
        b.backgroundColor = i==0 ? [self.accent colorWithAlphaComponent:0.35] : UIColor.clearColor;
        b.layer.cornerRadius = 9; b.tag=i;
        [b addTarget:self action:@selector(navPressed:) forControlEvents:UIControlEventTouchUpInside];
        [sidebar addSubview:b]; [self.navButtons addObject:b];
        [NSLayoutConstraint activateConstraints:@[
            [b.leadingAnchor constraintEqualToAnchor:sidebar.leadingAnchor],
            [b.trailingAnchor constraintEqualToAnchor:sidebar.trailingAnchor],
            [b.topAnchor constraintEqualToAnchor:sidebar.topAnchor constant:i*43],
            [b.heightAnchor constraintEqualToConstant:36]
        ]];
    }

    [NSLayoutConstraint activateConstraints:@[
        [self.panel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.panel.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [self.panel.widthAnchor constraintEqualToConstant:650],
        [self.panel.heightAnchor constraintEqualToConstant:390],
        [crown.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:18],
        [crown.topAnchor constraintEqualToAnchor:self.panel.topAnchor constant:7],
        [brand.leadingAnchor constraintEqualToAnchor:crown.trailingAnchor constant:12],
        [brand.topAnchor constraintEqualToAnchor:self.panel.topAnchor constant:17],
        [version.leadingAnchor constraintEqualToAnchor:brand.leadingAnchor],
        [version.topAnchor constraintEqualToAnchor:brand.bottomAnchor constant:2],
        [status.centerYAnchor constraintEqualToAnchor:brand.centerYAnchor],
        [status.trailingAnchor constraintEqualToAnchor:close.leadingAnchor constant:-15],
        [close.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-17],
        [close.centerYAnchor constraintEqualToAnchor:brand.centerYAnchor],
        [close.widthAnchor constraintEqualToConstant:30],
        [close.heightAnchor constraintEqualToConstant:32],
        [headerLine.topAnchor constraintEqualToAnchor:version.bottomAnchor constant:12],
        [headerLine.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:12],
        [headerLine.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-12],
        [headerLine.heightAnchor constraintEqualToConstant:1],
        [sidebar.topAnchor constraintEqualToAnchor:headerLine.bottomAnchor constant:14],
        [sidebar.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor constant:12],
        [sidebar.widthAnchor constraintEqualToConstant:128],
        [sidebar.bottomAnchor constraintEqualToAnchor:self.panel.bottomAnchor constant:-12],
        [sideLine.topAnchor constraintEqualToAnchor:headerLine.bottomAnchor constant:12],
        [sideLine.bottomAnchor constraintEqualToAnchor:self.panel.bottomAnchor constant:-12],
        [sideLine.leadingAnchor constraintEqualToAnchor:sidebar.trailingAnchor constant:10],
        [sideLine.widthAnchor constraintEqualToConstant:1],
        [self.content.topAnchor constraintEqualToAnchor:headerLine.bottomAnchor constant:13],
        [self.content.leadingAnchor constraintEqualToAnchor:sideLine.trailingAnchor constant:12],
        [self.content.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor constant:-13],
        [self.content.bottomAnchor constraintEqualToAnchor:self.panel.bottomAnchor constant:-13]
    ]];
}

- (void)addToggle:(NSString *)title key:(NSString *)key to:(UIView *)card y:(CGFloat)y {
    UILabel *l=[self label:title size:12 weight:UIFontWeightMedium color:[UIColor colorWithWhite:0.88 alpha:1]];
    l.translatesAutoresizingMaskIntoConstraints=NO;
    UISwitch *s=[UISwitch new]; s.translatesAutoresizingMaskIntoConstraints=NO;
    s.onTintColor=self.accent; s.transform=CGAffineTransformMakeScale(0.78,0.78);
    s.on=[self.prefs[key] boolValue]; s.accessibilityIdentifier=key;
    [s addTarget:self action:@selector(toggleChanged:) forControlEvents:UIControlEventValueChanged];
    [card addSubview:l]; [card addSubview:s];
    [NSLayoutConstraint activateConstraints:@[
        [l.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:14],
        [l.centerYAnchor constraintEqualToAnchor:s.centerYAnchor],
        [s.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-12],
        [s.topAnchor constraintEqualToAnchor:card.topAnchor constant:y]
    ]];
}

- (void)addAction:(NSString *)title to:(UIView *)card y:(CGFloat)y action:(SEL)action {
    UIButton *b=[UIButton buttonWithType:UIButtonTypeSystem]; b.translatesAutoresizingMaskIntoConstraints=NO;
    [b setTitle:title forState:UIControlStateNormal]; [b setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    b.titleLabel.font=[UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
    b.backgroundColor=[self.accent colorWithAlphaComponent:0.22]; b.layer.cornerRadius=9;
    b.layer.borderWidth=1; b.layer.borderColor=[self.accent colorWithAlphaComponent:0.5].CGColor;
    [b addTarget:self action:action forControlEvents:UIControlEventTouchUpInside]; [card addSubview:b];
    [NSLayoutConstraint activateConstraints:@[
        [b.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:12],
        [b.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-12],
        [b.topAnchor constraintEqualToAnchor:card.topAnchor constant:y],
        [b.heightAnchor constraintEqualToConstant:34]
    ]];
}

- (void)showTab:(NSString *)tab {
    self.activeTab=tab;
    for (UIButton *b in self.navButtons) {
        BOOL selected=b.tag==[@[@"Главная",@"Внешний вид",@"Настройки",@"Конфиги",@"О проекте"] indexOfObject:tab];
        b.backgroundColor=selected?[self.accent colorWithAlphaComponent:0.35]:UIColor.clearColor;
        [b setTitleColor:selected?UIColor.whiteColor:self.muted forState:UIControlStateNormal];
    }
    [self.content.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];

    if ([tab isEqualToString:@"Главная"]) {
        UIView *welcome=[self card:@"Главная" icon:@"✦"];
        UIView *design=[self card:@"Дизайн" icon:@"◉"];
        UIView *settings=[self card:@"Настройки" icon:@"⚙"];
        UIView *configs=[self card:@"Конфиги" icon:@"▣"];
        for (UIView *v in @[welcome,design,settings,configs]) { v.translatesAutoresizingMaskIntoConstraints=NO; [self.content addSubview:v]; }
        UILabel *hello=[self label:@"Привет!" size:20 weight:UIFontWeightBold color:UIColor.whiteColor]; hello.translatesAutoresizingMaskIntoConstraints=NO;
        UILabel *desc=[self label:@"Спасибо за использование\nSAMIX & ILYA MOD ♥" size:12 weight:UIFontWeightMedium color:self.muted]; desc.translatesAutoresizingMaskIntoConstraints=NO;
        [welcome addSubview:hello]; [welcome addSubview:desc];
        [NSLayoutConstraint activateConstraints:@[
            [welcome.leadingAnchor constraintEqualToAnchor:self.content.leadingAnchor],
            [welcome.topAnchor constraintEqualToAnchor:self.content.topAnchor],
            [welcome.widthAnchor constraintEqualToAnchor:self.content.widthAnchor multiplier:0.49],
            [welcome.heightAnchor constraintEqualToConstant:145],
            [design.trailingAnchor constraintEqualToAnchor:self.content.trailingAnchor],
            [design.topAnchor constraintEqualToAnchor:self.content.topAnchor],
            [design.leadingAnchor constraintEqualToAnchor:welcome.trailingAnchor constant:8],
            [design.widthAnchor constraintEqualToAnchor:welcome.widthAnchor],
            [design.heightAnchor constraintEqualToConstant:145],
            [settings.leadingAnchor constraintEqualToAnchor:self.content.leadingAnchor],
            [settings.topAnchor constraintEqualToAnchor:welcome.bottomAnchor constant:8],
            [settings.widthAnchor constraintEqualToAnchor:welcome.widthAnchor],
            [settings.heightAnchor constraintEqualToConstant:145],
            [configs.trailingAnchor constraintEqualToAnchor:self.content.trailingAnchor],
            [configs.topAnchor constraintEqualToAnchor:design.bottomAnchor constant:8],
            [configs.leadingAnchor constraintEqualToAnchor:settings.trailingAnchor constant:8],
            [configs.widthAnchor constraintEqualToAnchor:settings.widthAnchor],
            [configs.heightAnchor constraintEqualToConstant:145],
            [hello.leadingAnchor constraintEqualToAnchor:welcome.leadingAnchor constant:13],
            [hello.topAnchor constraintEqualToAnchor:welcome.topAnchor constant:50],
            [desc.leadingAnchor constraintEqualToAnchor:hello.leadingAnchor],
            [desc.topAnchor constraintEqualToAnchor:hello.bottomAnchor constant:6]
        ]];
        [self addToggle:@"Анимации" key:@"animations" to:settings y:48];
        [self addToggle:@"Размытие фона" key:@"blur" to:settings y:82];
        [self addToggle:@"Watermark" key:@"watermark" to:settings y:116];
        [self addAction:@"Сохранить конфиг" to:configs y:48 action:@selector(saveConfig)];
        [self addAction:@"Загрузить конфиг" to:configs y:88 action:@selector(loadConfig)];
        [self addAction:@"Сбросить настройки" to:configs y:128 action:@selector(resetConfig)];
        [self addAction:@"Сменить акцентный цвет" to:design y:52 action:@selector(nextAccent)];
        UILabel *color=[self label:@"Фиолетовый • Modern" size:11 weight:UIFontWeightMedium color:self.muted];
        color.translatesAutoresizingMaskIntoConstraints=NO; [design addSubview:color];
        [NSLayoutConstraint activateConstraints:@[[color.leadingAnchor constraintEqualToAnchor:design.leadingAnchor constant:13],[color.topAnchor constraintEqualToAnchor:design.topAnchor constant:105]]];
    } else if ([tab isEqualToString:@"Внешний вид"]) {
        UIView *card=[self card:@"Настройка интерфейса" icon:@"◉"]; card.translatesAutoresizingMaskIntoConstraints=NO; [self.content addSubview:card];
        [NSLayoutConstraint activateConstraints:@[[card.topAnchor constraintEqualToAnchor:self.content.topAnchor],[card.leadingAnchor constraintEqualToAnchor:self.content.leadingAnchor],[card.trailingAnchor constraintEqualToAnchor:self.content.trailingAnchor],[card.bottomAnchor constraintEqualToAnchor:self.content.bottomAnchor]]];
        [self addToggle:@"Анимации интерфейса" key:@"animations" to:card y:52];
        [self addToggle:@"Размытие подложки" key:@"blur" to:card y:92];
        [self addToggle:@"Показывать watermark" key:@"watermark" to:card y:132];
        UISlider *slider=[UISlider new]; slider.translatesAutoresizingMaskIntoConstraints=NO; slider.minimumValue=0.55; slider.maximumValue=1; slider.value=[self.prefs[@"opacity"] floatValue]; slider.minimumTrackTintColor=self.accent;
        [slider addTarget:self action:@selector(opacityChanged:) forControlEvents:UIControlEventValueChanged]; [card addSubview:slider];
        UILabel *op=[self label:@"Прозрачность панели" size:12 weight:UIFontWeightMedium color:UIColor.whiteColor]; op.translatesAutoresizingMaskIntoConstraints=NO; [card addSubview:op];
        [NSLayoutConstraint activateConstraints:@[[op.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:14],[op.topAnchor constraintEqualToAnchor:card.topAnchor constant:185],[slider.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:14],[slider.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-14],[slider.topAnchor constraintEqualToAnchor:op.bottomAnchor constant:12]]];
        [self addAction:@"Следующий акцентный цвет" to:card y:255 action:@selector(nextAccent)];
    } else if ([tab isEqualToString:@"Настройки"]) {
        UIView *card=[self card:@"Параметры приложения" icon:@"⚙"]; card.translatesAutoresizingMaskIntoConstraints=NO; [self.content addSubview:card];
        [NSLayoutConstraint activateConstraints:@[[card.topAnchor constraintEqualToAnchor:self.content.topAnchor],[card.leadingAnchor constraintEqualToAnchor:self.content.leadingAnchor],[card.trailingAnchor constraintEqualToAnchor:self.content.trailingAnchor],[card.bottomAnchor constraintEqualToAnchor:self.content.bottomAnchor]]];
        [self addToggle:@"Анимации" key:@"animations" to:card y:52];
        [self addToggle:@"Размытие фона" key:@"blur" to:card y:92];
        [self addToggle:@"Watermark" key:@"watermark" to:card y:132];
        [self addToggle:@"Звуковые уведомления" key:@"sounds" to:card y:172];
        [self addAction:@"Сохранить настройки" to:card y:235 action:@selector(saveConfig)];
    } else if ([tab isEqualToString:@"Конфиги"]) {
        UIView *card=[self card:@"Управление конфигурацией" icon:@"▣"]; card.translatesAutoresizingMaskIntoConstraints=NO; [self.content addSubview:card];
        [NSLayoutConstraint activateConstraints:@[[card.topAnchor constraintEqualToAnchor:self.content.topAnchor],[card.leadingAnchor constraintEqualToAnchor:self.content.leadingAnchor],[card.trailingAnchor constraintEqualToAnchor:self.content.trailingAnchor],[card.bottomAnchor constraintEqualToAnchor:self.content.bottomAnchor]]];
        [self addAction:@"Сохранить текущий конфиг" to:card y:55 action:@selector(saveConfig)];
        [self addAction:@"Загрузить сохранённый конфиг" to:card y:100 action:@selector(loadConfig)];
        [self addAction:@"Сбросить к стандартным" to:card y:145 action:@selector(resetConfig)];
        UILabel *note=[self label:@"Настройки хранятся локально на устройстве." size:11 weight:UIFontWeightRegular color:self.muted]; note.translatesAutoresizingMaskIntoConstraints=NO; [card addSubview:note];
        [NSLayoutConstraint activateConstraints:@[[note.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:14],[note.topAnchor constraintEqualToAnchor:card.topAnchor constant:205]]];
    } else {
        UIView *card=[self card:@"SAMIX & ILYA MOD" icon:@"♛"]; card.translatesAutoresizingMaskIntoConstraints=NO; [self.content addSubview:card];
        UILabel *about=[self label:@"Premium Edition v1.0\nМинималистичный интерфейс с локальными настройками.\nMade with ♥" size:14 weight:UIFontWeightMedium color:self.muted]; about.translatesAutoresizingMaskIntoConstraints=NO; [card addSubview:about];
        [NSLayoutConstraint activateConstraints:@[[card.topAnchor constraintEqualToAnchor:self.content.topAnchor],[card.leadingAnchor constraintEqualToAnchor:self.content.leadingAnchor],[card.trailingAnchor constraintEqualToAnchor:self.content.trailingAnchor],[card.bottomAnchor constraintEqualToAnchor:self.content.bottomAnchor],[about.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:14],[about.topAnchor constraintEqualToAnchor:card.topAnchor constant:58]]];
    }
}

- (void)navPressed:(UIButton *)sender {
    NSArray *tabs=@[@"Главная",@"Внешний вид",@"Настройки",@"Конфиги",@"О проекте"];
    [self showTab:tabs[sender.tag]];
}
- (void)toggleChanged:(UISwitch *)sender { self.prefs[sender.accessibilityIdentifier]=@(sender.isOn); [self savePrefs]; }
- (void)opacityChanged:(UISlider *)sender { self.prefs[@"opacity"]=@(sender.value); self.panel.alpha=sender.value; [self savePrefs]; }
- (void)nextAccent { self.accentIndex=(self.accentIndex+1)%[self accents].count; [self savePrefs]; self.panel.layer.borderColor=self.accent.CGColor; self.panel.layer.shadowColor=self.accent.CGColor; [self showTab:self.activeTab]; }
- (void)saveConfig { [self savePrefs]; [self toast:@"Конфиг сохранён"]; }
- (void)loadConfig { NSDictionary *d=[[NSUserDefaults standardUserDefaults] dictionaryForKey:@"SAMIXPrefs"]; if(d) self.prefs=[d mutableCopy]; [self savePrefs]; [self showTab:self.activeTab]; [self toast:@"Конфиг загружен"]; }
- (void)resetConfig { self.prefs=[@{@"animations":@YES,@"blur":@YES,@"watermark":@YES,@"sounds":@NO,@"opacity":@0.92,@"style":@"Modern"} mutableCopy]; self.accentIndex=0; [self savePrefs]; self.panel.alpha=0.92; self.panel.layer.borderColor=self.accent.CGColor; [self showTab:self.activeTab]; [self toast:@"Настройки сброшены"]; }
- (void)toast:(NSString *)message { UILabel *l=[self label:message size:12 weight:UIFontWeightSemibold color:UIColor.whiteColor]; l.textAlignment=NSTextAlignmentCenter; l.backgroundColor=[self.accent colorWithAlphaComponent:0.95]; l.layer.cornerRadius=9; l.clipsToBounds=YES; l.frame=CGRectMake(40,self.view.bounds.size.height-75,self.view.bounds.size.width-80,34); l.autoresizingMask=UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleTopMargin; [self.view addSubview:l]; [UIView animateWithDuration:0.25 delay:1.5 options:0 animations:^{l.alpha=0;} completion:^(BOOL done){[l removeFromSuperview];}]; }
- (void)closePanel { self.view.window.hidden=YES; }

@end

static UIWindow *SAMIXDemoWindow;
__attribute__((constructor))
static void SAMIXStartVisualDemo(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(2.0*NSEC_PER_SEC)),dispatch_get_main_queue(), ^{
            UIApplication *app=UIApplication.sharedApplication; UIWindowScene *scene=nil;
            for(UIScene *candidate in app.connectedScenes) if([candidate isKindOfClass:UIWindowScene.class]){scene=(UIWindowScene *)candidate;break;}
            if(!scene)return;
            SAMIXDemoWindow=[[UIWindow alloc]initWithWindowScene:scene];
            SAMIXDemoWindow.frame=scene.screen.bounds; SAMIXDemoWindow.windowLevel=UIWindowLevelAlert-1;
            SAMIXDemoWindow.backgroundColor=UIColor.clearColor; SAMIXDemoWindow.rootViewController=[SAMIXDemoController new]; SAMIXDemoWindow.hidden=NO;
        });
    });
}
