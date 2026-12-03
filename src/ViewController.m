
#import "ViewController.h"
#import <QuartzCore/QuartzCore.h>
#import <mach/mach.h>

@interface ViewController ()

@property (nonatomic, retain) UILabel *dialogueLabel;
@property (nonatomic, retain) UILabel *nameLabel;
@property (nonatomic, retain) UILabel *statusLabel;
@property (nonatomic, retain) UIView *dialogueBox;
@property (nonatomic, retain) UIButton *nextButton;

@property (nonatomic, retain) UIImageView *backgroundImageView;
@property (nonatomic, retain) UIImageView *leftBodyView;
@property (nonatomic, retain) UIImageView *rightBodyView;
@property (nonatomic, retain) UIImageView *headView;

@property (nonatomic, assign) NSInteger stepIndex;

- (void)onNextTap:(id)sender;
- (void)updateScreen;
- (float)usedMemoryMB;
- (UIImage *)loadImageAtPaths:(NSArray *)paths;
- (UIImage *)loadMonikaPart:(NSString *)filename;

@end

@implementation ViewController

@synthesize dialogueLabel = _dialogueLabel;
@synthesize nameLabel = _nameLabel;
@synthesize statusLabel = _statusLabel;
@synthesize dialogueBox = _dialogueBox;
@synthesize nextButton = _nextButton;

@synthesize backgroundImageView = _backgroundImageView;
@synthesize leftBodyView = _leftBodyView;
@synthesize rightBodyView = _rightBodyView;
@synthesize headView = _headView;

@synthesize stepIndex = _stepIndex;

- (void)dealloc {
    [_dialogueLabel release];
    [_nameLabel release];
    [_statusLabel release];
    [_dialogueBox release];
    [_nextButton release];

    [_backgroundImageView release];
    [_leftBodyView release];
    [_rightBodyView release];
    [_headView release];

    [super dealloc];
}

- (float)usedMemoryMB {
    task_basic_info_data_t info;
    mach_msg_type_number_t size = sizeof(info);

    kern_return_t kr = task_info(
        mach_task_self(),
        TASK_BASIC_INFO,
        (task_info_t)&info,
        &size
    );

    if (kr == KERN_SUCCESS) {
        return (float)info.resident_size /
            (1024.0f * 1024.0f);
    }

    return 0.0f;
}

- (UIImage *)loadImageAtPaths:(NSArray *)paths {
    NSString *root = [[NSBundle mainBundle] resourcePath];

    for (NSString *relativePath in paths) {
        NSString *fullPath =
            [root stringByAppendingPathComponent:relativePath];

        UIImage *image =
            [UIImage imageWithContentsOfFile:fullPath];

        if (image) {
            return image;
        }
    }

    return nil;
}

// Загружаем конкретную часть Моники
- (UIImage *)loadMonikaPart:(NSString *)filename {
    NSArray *folders = [NSArray arrayWithObjects:
        @"Images/Characters/Monika",
        @"Resources/Images/Characters/Monika",
        @"Characters/Monika",
        nil
    ];

    NSMutableArray *paths = [NSMutableArray array];

    for (NSString *folder in folders) {
        [paths addObject:
            [folder stringByAppendingPathComponent:filename]];
    }

    return [self loadImageAtPaths:paths];
}

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor =
        [UIColor colorWithWhite:0.1f alpha:1.0f];

    // Фон класса
    self.backgroundImageView =
        [[[UIImageView alloc] init] autorelease];

    self.backgroundImageView.contentMode =
        UIViewContentModeScaleAspectFill;

    self.backgroundImageView.clipsToBounds = YES;

    self.backgroundImageView.image =
        [self loadImageAtPaths:[NSArray arrayWithObjects:
            @"Images/Backgrounds/class.png",
            @"Resources/Images/Backgrounds/class.png",
            @"Backgrounds/class.png",
            @"class.png",
            nil
        ]];

    [self.view addSubview:self.backgroundImageView];

    // Левая половина тела
    self.leftBodyView =
        [[[UIImageView alloc] init] autorelease];

    self.leftBodyView.contentMode =
        UIViewContentModeScaleAspectFit;

    self.leftBodyView.image =
        [self loadMonikaPart:@"1l.png"];

    self.leftBodyView.userInteractionEnabled = NO;

    [self.view addSubview:self.leftBodyView];

    // Правая половина тела
    self.rightBodyView =
        [[[UIImageView alloc] init] autorelease];

    self.rightBodyView.contentMode =
        UIViewContentModeScaleAspectFit;

    self.rightBodyView.image =
        [self loadMonikaPart:@"1r.png"];

    self.rightBodyView.userInteractionEnabled = NO;

    [self.view addSubview:self.rightBodyView];

    // Голова Моники
    self.headView =
        [[[UIImageView alloc] init] autorelease];

    self.headView.contentMode =
        UIViewContentModeScaleAspectFit;

    self.headView.image =
        [self loadMonikaPart:@"a.png"];

    self.headView.userInteractionEnabled = NO;

    [self.view addSubview:self.headView];

    // Информация о памяти
    self.statusLabel =
        [[[UILabel alloc] init] autorelease];

    self.statusLabel.backgroundColor =
        [UIColor colorWithWhite:0.0f alpha:0.45f];

    self.statusLabel.textColor = [UIColor whiteColor];
    self.statusLabel.font =
        [UIFont systemFontOfSize:9.0f];

    self.statusLabel.textAlignment =
        NSTextAlignmentCenter;

    [self.view addSubview:self.statusLabel];

    // Окно диалога
    self.dialogueBox =
        [[[UIView alloc] init] autorelease];

    self.dialogueBox.backgroundColor =
        [UIColor colorWithWhite:1.0f alpha:0.94f];

    self.dialogueBox.layer.cornerRadius = 8.0f;
    self.dialogueBox.layer.borderWidth = 2.0f;

    self.dialogueBox.layer.borderColor =
        [UIColor colorWithRed:0.95f
                        green:0.55f
                         blue:0.70f
                        alpha:1.0f].CGColor;

    self.dialogueBox.userInteractionEnabled = NO;

    [self.view addSubview:self.dialogueBox];

    // Имя
    self.nameLabel =
        [[[UILabel alloc] init] autorelease];

    self.nameLabel.backgroundColor = [UIColor clearColor];

    self.nameLabel.font =
        [UIFont boldSystemFontOfSize:13.0f];

    self.nameLabel.textColor =
        [UIColor colorWithRed:0.75f
                        green:0.20f
                         blue:0.42f
                        alpha:1.0f];

    [self.dialogueBox addSubview:self.nameLabel];

    // Диалог
    self.dialogueLabel =
        [[[UILabel alloc] init] autorelease];

    self.dialogueLabel.backgroundColor = [UIColor clearColor];

    self.dialogueLabel.font =
        [UIFont systemFontOfSize:13.0f];

    self.dialogueLabel.textColor =
        [UIColor colorWithWhite:0.12f alpha:1.0f];

    self.dialogueLabel.numberOfLines = 0;
    self.dialogueLabel.userInteractionEnabled = NO;

    [self.dialogueBox addSubview:self.dialogueLabel];

    // Кнопка Далее
    self.nextButton =
        [UIButton buttonWithType:UIButtonTypeCustom];

    self.nextButton.backgroundColor =
        [UIColor colorWithRed:0.95f
                        green:0.48f
                         blue:0.66f
                        alpha:1.0f];

    self.nextButton.layer.cornerRadius = 7.0f;

    self.nextButton.titleLabel.font =
        [UIFont boldSystemFontOfSize:13.0f];

    [self.nextButton setTitle:@"Далее"
                     forState:UIControlStateNormal];

    [self.nextButton setTitleColor:[UIColor whiteColor]
                          forState:UIControlStateNormal];

    [self.nextButton addTarget:self
                        action:@selector(onNextTap:)
              forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:self.nextButton];

    self.stepIndex = 0;

    [self updateScreen];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    CGRect bounds = self.view.bounds;

    CGFloat width = bounds.size.width;
    CGFloat height = bounds.size.height;

    self.backgroundImageView.frame = bounds;

    // Все части персонажа используют одинаковый квадратный холст.
    CGFloat characterSize = height - 115.0f;

    if (characterSize < 100.0f) {
        characterSize = 100.0f;
    }

    CGFloat characterX = (width - characterSize) / 2.0f;

    CGRect characterFrame = CGRectMake(
        characterX,
        0.0f,
        characterSize,
        characterSize
    );

    self.leftBodyView.frame = characterFrame;
    self.rightBodyView.frame = characterFrame;
    self.headView.frame = characterFrame;

    self.statusLabel.frame = CGRectMake(
        5.0f, 4.0f, 170.0f, 15.0f
    );

    CGFloat boxHeight = 112.0f;

    self.dialogueBox.frame = CGRectMake(
        10.0f,
        height - boxHeight - 6.0f,
        width - 20.0f,
        boxHeight
    );

    self.nameLabel.frame = CGRectMake(
        12.0f, 7.0f, width - 44.0f, 19.0f
    );

    self.dialogueLabel.frame = CGRectMake(
        12.0f, 29.0f, width - 44.0f, 43.0f
    );

    self.nextButton.frame = CGRectMake(
        width - 105.0f,
        height - 43.0f,
        85.0f,
        30.0f
    );

    [self.view bringSubviewToFront:self.dialogueBox];
    [self.view bringSubviewToFront:self.nextButton];
    [self.view bringSubviewToFront:self.statusLabel];
}

- (void)onNextTap:(id)sender {
    self.stepIndex = (self.stepIndex + 1) % 6;
    [self updateScreen];
}

- (void)updateScreen {
    NSArray *expressions = [NSArray arrayWithObjects:
        @"a.png",
        @"b.png",
        @"c.png",
        @"d.png",
        @"e.png",
        @"f.png",
        nil
    ];

    NSArray *lines = [NSArray arrayWithObjects:
        @"Привет! Добро пожаловать в Литературный клуб! Я Моника.",
        @"Рада, что ты решил заглянуть к нам!",
        @"У нас очень дружный клуб.",
        @"Мы любим читать и писать стихи.",
        @"Надеюсь, тебе здесь понравится!",
        @"Ну что, готов познакомиться с остальными?",
        nil
    ];

    NSString *expression =
        [expressions objectAtIndex:self.stepIndex];

    UIImage *head =
        [self loadMonikaPart:expression];

    if (head) {
        self.headView.image = head;
    }

    self.nameLabel.text = @"Моника";

    self.dialogueLabel.text =
        [lines objectAtIndex:self.stepIndex];

    CGSize bounds = self.view.bounds.size;

    self.statusLabel.text =
        [NSString stringWithFormat:
            @"%.0fx%.0f pt | ОЗУ: %.1f МБ",
            bounds.width,
            bounds.height,
            [self usedMemoryMB]
        ];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:
    (UIInterfaceOrientation)interfaceOrientation {

    return UIInterfaceOrientationIsLandscape(
        interfaceOrientation
    );
}

@end
