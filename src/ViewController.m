#import "ViewController.h"
#import <QuartzCore/QuartzCore.h>
#import <mach/mach.h>

@interface ViewController ()
@property (nonatomic, retain) UILabel *dialogueLabel;
@property (nonatomic, retain) UILabel *statusLabel;
@property (nonatomic, assign) NSInteger stepIndex;
@end

@implementation ViewController

@synthesize dialogueLabel = _dialogueLabel;
@synthesize statusLabel = _statusLabel;
@synthesize stepIndex = _stepIndex;

- (void)dealloc {
    [_dialogueLabel release];
        [_statusLabel release];
            [super dealloc];
            }

            - (float)usedMemoryMB {
                task_basic_info_data_t info;
                    mach_msg_type_number_t size = sizeof(info);
                        kern_return_t kr = task_info(mach_task_self(), TASK_BASIC_INFO, (task_info_t)&info, &size);
                            if (kr == KERN_SUCCESS) {
                                    return (float)info.resident_size / (1024.0f * 1024.0f);
                                        }
                                            return 0.0f;
                                            }

                                            - (void)viewDidLoad {
                                                [super viewDidLoad];
                                                    self.view.backgroundColor = [UIColor colorWithRed:1.0f green:0.90f blue:0.94f alpha:1.0f];

                                                        UILabel *titleLabel = [[[UILabel alloc] initWithFrame:CGRectMake(20, 14, 440, 28)] autorelease];
                                                            titleLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth;
                                                                titleLabel.backgroundColor = [UIColor clearColor];
                                                                    titleLabel.textAlignment = NSTextAlignmentCenter;
                                                                        titleLabel.font = [UIFont boldSystemFontOfSize:18.0f];
                                                                            titleLabel.textColor = [UIColor colorWithRed:0.73f green:0.16f blue:0.42f alpha:1.0f];
                                                                                titleLabel.text = @"Doki Doki Literature Club — iPod touch 4 (iOS 6.1.6)";
                                                                                    [self.view addSubview:titleLabel];

                                                                                        self.statusLabel = [[[UILabel alloc] initWithFrame:CGRectMake(20, 44, 440, 42)] autorelease];
                                                                                            self.statusLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth;
                                                                                                self.statusLabel.backgroundColor = [UIColor clearColor];
                                                                                                    self.statusLabel.textAlignment = NSTextAlignmentCenter;
                                                                                                        self.statusLabel.numberOfLines = 2;
                                                                                                            self.statusLabel.font = [UIFont systemFontOfSize:13.0f];
                                                                                                                self.statusLabel.textColor = [UIColor darkGrayColor];
                                                                                                                    [self.view addSubview:self.statusLabel];

                                                                                                                        UIView *box = [[[UIView alloc] initWithFrame:CGRectMake(24, 96, 432, 144)] autorelease];
                                                                                                                            box.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
                                                                                                                                box.backgroundColor = [UIColor colorWithWhite:1.0f alpha:0.95f];
                                                                                                                                    box.layer.cornerRadius = 10.0f;
                                                                                                                                        box.layer.borderWidth = 3.0f;
                                                                                                                                            box.layer.borderColor = [UIColor colorWithRed:1.0f green:0.52f blue:0.70f alpha:1.0f].CGColor;
                                                                                                                                                [self.view addSubview:box];

                                                                                                                                                    self.dialogueLabel = [[[UILabel alloc] initWithFrame:CGRectMake(16, 12, 400, 120)] autorelease];
                                                                                                                                                        self.dialogueLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
                                                                                                                                                            self.dialogueLabel.backgroundColor = [UIColor clearColor];
                                                                                                                                                                self.dialogueLabel.numberOfLines = 0;
                                                                                                                                                                    self.dialogueLabel.font = [UIFont systemFontOfSize:16.0f];
                                                                                                                                                                        self.dialogueLabel.textColor = [UIColor colorWithWhite:0.15f alpha:1.0f];
                                                                                                                                                                            [box addSubview:self.dialogueLabel];

                                                                                                                                                                                UIButton *nextBtn = [UIButton buttonWithType:UIButtonTypeCustom];
                                                                                                                                                                                    nextBtn.frame = CGRectMake(140, 254, 200, 44);
                                                                                                                                                                                        nextBtn.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin | UIViewAutoresizingFlexibleTopMargin;
                                                                                                                                                                                            nextBtn.backgroundColor = [UIColor colorWithRed:1.0f green:0.52f blue:0.70f alpha:1.0f];
                                                                                                                                                                                                nextBtn.layer.cornerRadius = 8.0f;
                                                                                                                                                                                                    nextBtn.titleLabel.font = [UIFont boldSystemFontOfSize:16.0f];
                                                                                                                                                                                                        [nextBtn setTitle:@"Далее (Тест касания)" forState:UIControlStateNormal];
                                                                                                                                                                                                            [nextBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
                                                                                                                                                                                                                [nextBtn addTarget:self action:@selector(onNextTap) forControlEvents:UIControlEventTouchUpInside];
                                                                                                                                                                                                                    [self.view addSubview:nextBtn];

                                                                                                                                                                                                                        self.stepIndex = 0;
                                                                                                                                                                                                                            [self updateScreen];
                                                                                                                                                                                                                            }

                                                                                                                                                                                                                            - (void)onNextTap {
                                                                                                                                                                                                                                self.stepIndex = (self.stepIndex + 1) % 3;
                                                                                                                                                                                                                                    [self updateScreen];
                                                                                                                                                                                                                                    }

                                                                                                                                                                                                                                    - (void)updateScreen {
                                                                                                                                                                                                                                        NSArray *lines = @[
                                                                                                                                                                                                                                                @"Моника: «Привет! Если ты читаешь этот текст на экране iPod touch 4, значит нативный движок под ARMv7 и iOS 6.1.6 успешно заработал!»",
                                                                                                                                                                                                                                                        @"Саёри: «Кириллица отображается чётко, альбомный режим включён, а сенсорный экран отлично реагирует на нажатия!»",
                                                                                                                                                                                                                                                                @"Юри: «Теперь мы готовы перенести все четыре акта сюжета, спрайты, фоны и музыку из твоей копии игры.»"
                                                                                                                                                                                                                                                                    ];
                                                                                                                                                                                                                                                                        self.dialogueLabel.text = [lines objectAtIndex:self.stepIndex];
                                                                                                                                                                                                                                                                            CGSize bounds = self.view.bounds.size;
                                                                                                                                                                                                                                                                                self.statusLabel.text = [NSString stringWithFormat:@"Экран: %.0fx%.0f pt (Retina x%.0f) | Занято ОЗУ: %.1f МБ\nНажми кнопку ниже для проверки текста",
                                                                                                                                                                                                                                                                                                             bounds.width, bounds.height, [UIScreen mainScreen].scale, [self usedMemoryMB]];
                                                                                                                                                                                                                                                                                                             }

                                                                                                                                                                                                                                                                                                             - (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
                                                                                                                                                                                                                                                                                                                 return UIInterfaceOrientationIsLandscape(interfaceOrientation);
                                                                                                                                                                                                                                                                                                                 }

                                                                                                                                                                                                                                                                                                                 - (BOOL)shouldAutorotate {
                                                                                                                                                                                                                                                                                                                     return YES;
                                                                                                                                                                                                                                                                                                                     }

                                                                                                                                                                                                                                                                                                                     - (UIInterfaceOrientationMask)supportedInterfaceOrientations {
                                                                                                                                                                                                                                                                                                                         return UIInterfaceOrientationMaskLandscape;
                                                                                                                                                                                                                                                                                                                         }

                                                                                                                                                                                                                                                                                                                         @end
                                                                                                                                                                                                                                                                                                                         