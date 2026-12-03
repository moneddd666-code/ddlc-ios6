
#import "ViewController.h"
#import <QuartzCore/QuartzCore.h>
#import <mach/mach.h>

@interface ViewController ()

@property (nonatomic, retain) UILabel *dialogueLabel;
@property (nonatomic, retain) UILabel *statusLabel;
@property (nonatomic, retain) UIView *dialogueBox;
@property (nonatomic, retain) UIButton *nextButton;
@property (nonatomic, assign) NSInteger stepIndex;

- (void)onNextTap:(id)sender;
- (void)updateScreen;
- (float)usedMemoryMB;

@end

@implementation ViewController

@synthesize dialogueLabel = _dialogueLabel;
@synthesize statusLabel = _statusLabel;
@synthesize dialogueBox = _dialogueBox;
@synthesize nextButton = _nextButton;
@synthesize stepIndex = _stepIndex;

- (void)dealloc {
    [_dialogueLabel release];
    [_statusLabel release];
    [_dialogueBox release];
    [_nextButton release];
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

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor =
        [UIColor colorWithRed:1.0f
                        green:0.90f
                         blue:0.94f
                        alpha:1.0f];

    // Заголовок
    UILabel *title = [[UILabel alloc] init];
    title.backgroundColor = [UIColor clearColor];
    title.textAlignment = NSTextAlignmentCenter;
    title.font = [UIFont boldSystemFontOfSize:17.0f];
    title.textColor =
        [UIColor colorWithRed:0.73f
                        green:0.16f
                         blue:0.42f
                        alpha:1.0f];

    title.text = @"Doki Doki Literature Club";
    title.numberOfLines = 1;

    [self.view addSubview:title];
    [title release];

    // Информация о системе
    self.statusLabel = [[[UILabel alloc] init] autorelease];
    self.statusLabel.backgroundColor = [UIColor clearColor];
    self.statusLabel.textAlignment = NSTextAlignmentCenter;
    self.statusLabel.numberOfLines = 2;
    self.statusLabel.font = [UIFont systemFontOfSize:11.0f];
    self.statusLabel.textColor = [UIColor darkGrayColor];

    [self.view addSubview:self.statusLabel];

    // Окно диалога
    self.dialogueBox = [[[UIView alloc] init] autorelease];

    self.dialogueBox.backgroundColor =
        [UIColor colorWithWhite:1.0f alpha:0.95f];

    self.dialogueBox.layer.cornerRadius = 9.0f;
    self.dialogueBox.layer.borderWidth = 3.0f;

    self.dialogueBox.layer.borderColor =
        [UIColor colorWithRed:1.0f
                        green:0.52f
                         blue:0.70f
                        alpha:1.0f].CGColor;

    // Окно не должно перехватывать касания
    self.dialogueBox.userInteractionEnabled = NO;

    [self.view addSubview:self.dialogueBox];

    // Текст диалога
    self.dialogueLabel = [[[UILabel alloc] init] autorelease];

    self.dialogueLabel.backgroundColor = [UIColor clearColor];
    self.dialogueLabel.numberOfLines = 0;
    self.dialogueLabel.font = [UIFont systemFontOfSize:15.0f];
    self.dialogueLabel.textColor =
        [UIColor colorWithWhite:0.15f alpha:1.0f];

    self.dialogueLabel.textAlignment = NSTextAlignmentLeft;
    self.dialogueLabel.userInteractionEnabled = NO;

    [self.dialogueBox addSubview:self.dialogueLabel];

    // Кнопка Далее
    self.nextButton =
        [UIButton buttonWithType:UIButtonTypeCustom];

    self.nextButton.backgroundColor =
        [UIColor colorWithRed:1.0f
                        green:0.52f
                         blue:0.70f
                        alpha:1.0f];

    self.nextButton.layer.cornerRadius = 8.0f;

    self.nextButton.titleLabel.font =
        [UIFont boldSystemFontOfSize:14.0f];

    [self.nextButton setTitle:@"Далее"
                     forState:UIControlStateNormal];

    [self.nextButton setTitleColor:[UIColor whiteColor]
                          forState:UIControlStateNormal];

    [self.nextButton addTarget:self
                        action:@selector(onNextTap:)
              forControlEvents:UIControlEventTouchUpInside];

    self.nextButton.userInteractionEnabled = YES;
    self.nextButton.enabled = YES;
    self.nextButton.exclusiveTouch = YES;

    [self.view addSubview:self.nextButton];

    self.stepIndex = 0;

    [self updateScreen];
}

// Пересчёт координат при изменении размера экрана
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    CGRect bounds = self.view.bounds;

    CGFloat width = bounds.size.width;
    CGFloat height = bounds.size.height;

    // Заголовок
    UILabel *title = nil;

    for (UIView *view in self.view.subviews) {
        if ([view isKindOfClass:[UILabel class]] &&
            view != self.statusLabel) {
            title = (UILabel *)view;
            break;
        }
    }

    if (title) {
        title.frame = CGRectMake(
            10, 8, width - 20, 26
        );
    }

    // Системная информация
    self.statusLabel.frame = CGRectMake(
        12, 36, width - 24, 42
    );

    // Диалоговое окно
    CGFloat boxX = 16.0f;
    CGFloat boxY = 84.0f;
    CGFloat boxWidth = width - 32.0f;
    CGFloat boxHeight = height - 160.0f;

    if (boxHeight < 90.0f) {
        boxHeight = 90.0f;
    }

    self.dialogueBox.frame = CGRectMake(
        boxX, boxY, boxWidth, boxHeight
    );

    // Текст внутри окна
    self.dialogueLabel.frame = CGRectMake(
        12, 10,
        boxWidth - 24,
        boxHeight - 20
    );

    // Кнопка относительно нижнего края
    CGFloat buttonWidth = 210.0f;
    CGFloat buttonHeight = 42.0f;

    self.nextButton.frame = CGRectMake(
        (width - buttonWidth) / 2.0f,
        height - buttonHeight - 12.0f,
        buttonWidth,
        buttonHeight
    );

    [self.view bringSubviewToFront:self.nextButton];
}

- (void)onNextTap:(id)sender {
    self.stepIndex = (self.stepIndex + 1) % 3;
    [self updateScreen];
}

- (void)updateScreen {

    NSArray *lines = [NSArray arrayWithObjects:

        @"Моника: «Привет! Если ты читаешь этот текст на экране iPod touch 4, значит нативный движок под ARMv7 и iOS 6.1.6 успешно заработал!»",

        @"Саёри: «Кириллица отображается чётко, альбомный режим включён, а сенсорный экран отлично реагирует на нажатия!»",

        @"Юри: «Теперь мы готовы перенести все четыре акта сюжета, спрайты, фоны и музыку из твоей копии игры.»",

        nil
    ];

    self.dialogueLabel.text =
        [lines objectAtIndex:self.stepIndex];

    CGSize bounds = self.view.bounds.size;

    self.statusLabel.text =
        [NSString stringWithFormat:
            @"Экран: %.0fx%.0f pt | Retina x%.0f | ОЗУ: %.1f МБ",
            bounds.width,
            bounds.height,
            [UIScreen mainScreen].scale,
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
