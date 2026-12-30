//
//  LicensesViewController.m
//  Cyanide
//

#import "LicensesViewController.h"
#import "../Localization/CyanideLanguage.h"

#pragma mark - LicenseTextViewController

@interface LicenseTextViewController : UIViewController
@property (nonatomic, copy) NSArray<NSString *> *files;
@end

@implementation LicenseTextViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.systemBackgroundColor;

    NSMutableArray<NSString *> *texts = [NSMutableArray array];
    for (NSString *file in self.files) {
        NSString *path = [NSBundle.mainBundle pathForResource:file ofType:nil];
        NSString *text = path ? [NSString stringWithContentsOfFile:path
                                                          encoding:NSUTF8StringEncoding
                                                             error:nil] : nil;
        [texts addObject:text ?: CyanideLocalized([NSString stringWithFormat:@"%@ is missing from this build.", file])];
    }

    UITextView *view = [[UITextView alloc] init];
    view.translatesAutoresizingMaskIntoConstraints = NO;
    view.editable = NO;
    view.alwaysBounceVertical = YES;
    view.dataDetectorTypes = UIDataDetectorTypeLink;
    view.textContainerInset = UIEdgeInsetsMake(16.0, 12.0, 24.0, 12.0);
    view.font = [UIFont preferredFontForTextStyle:UIFontTextStyleFootnote];
    view.adjustsFontForContentSizeCategory = YES;
    // The texts are English in every app language.
    view.textAlignment = NSTextAlignmentLeft;
    view.semanticContentAttribute = UISemanticContentAttributeForceLeftToRight;
    view.text = [texts componentsJoinedByString:@"\n\n\n"];
    [self.view addSubview:view];
    [NSLayoutConstraint activateConstraints:@[
        [view.topAnchor      constraintEqualToAnchor:self.view.topAnchor],
        [view.bottomAnchor   constraintEqualToAnchor:self.view.bottomAnchor],
        [view.leadingAnchor  constraintEqualToAnchor:self.view.safeAreaLayoutGuide.leadingAnchor],
        [view.trailingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.trailingAnchor],
    ]];
}

@end

#pragma mark - LicensesViewController

@implementation LicensesViewController

+ (NSArray<NSDictionary *> *)entries
{
    // Xcode copies these files to the top level of the app bundle.
    return @[
        @{ @"name": @"Cyanide",         @"license": @"AGPL-3.0", @"files": @[ @"LICENSE" ] },
        @{ @"name": @"Terminus",        @"license": @"GPL-3.0",
           @"files": @[ @"NOTICE-Terminus.txt", @"PROVENANCE.txt", @"LICENSE-Terminus-GPL-3.0.txt" ] },
        @{ @"name": @"libgrabkernel2",  @"license": @"MIT",      @"files": @[ @"LICENSE-libgrabkernel2" ] },
        @{ @"name": @"partial",         @"license": @"MIT",      @"files": @[ @"LICENSE-partial" ] },
    ];
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.title = @"Licenses";
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return (NSInteger)LicensesViewController.entries.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"license"];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:@"license"];
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    }
    NSDictionary *entry = LicensesViewController.entries[(NSUInteger)indexPath.row];
    cell.textLabel.text = entry[@"name"];
    cell.detailTextLabel.text = entry[@"license"];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSDictionary *entry = LicensesViewController.entries[(NSUInteger)indexPath.row];
    LicenseTextViewController *text = [[LicenseTextViewController alloc] init];
    text.title = entry[@"name"];
    text.files = entry[@"files"];
    [self.navigationController pushViewController:text animated:YES];
}

@end
