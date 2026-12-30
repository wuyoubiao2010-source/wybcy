//
//  LanguageViewController.m
//  Cyanide
//

#import "LanguageViewController.h"
#import "Localization/CyanideLanguage.h"

@implementation LanguageViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.title = CyanideLocalized(@"Language");
    self.tableView.backgroundColor = UIColor.systemGroupedBackgroundColor;
    self.tableView.rowHeight = UITableViewAutomaticDimension;
    self.tableView.estimatedRowHeight = 48.0;
    [self.tableView registerClass:UITableViewCell.class
           forCellReuseIdentifier:@"language"];
}

- (NSArray<NSString *> *)languages
{
    return CyanideLanguageSupportedCodes();
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return 1 + (NSInteger)self.languages.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"language"
                                                            forIndexPath:indexPath];
    cell.accessoryType = UITableViewCellAccessoryNone;
    UIListContentConfiguration *content = [UIListContentConfiguration subtitleCellConfiguration];
    content.textProperties.numberOfLines = 0;
    content.secondaryTextProperties.numberOfLines = 0;
    cell.selectionStyle = UITableViewCellSelectionStyleDefault;

    NSString *stored = CyanideLanguageOverride();
    if (indexPath.row == 0) {
        content.text = CyanideLocalized(@"Follow System");
        content.secondaryText = CyanideLanguageNativeName(CyanideLanguageSystemCode());
        if (!stored.length) cell.accessoryType = UITableViewCellAccessoryCheckmark;
    } else {
        NSString *code = self.languages[indexPath.row - 1];
        content.text = CyanideLanguageNativeName(code);
        if ([stored isEqualToString:code]) cell.accessoryType = UITableViewCellAccessoryCheckmark;
    }
    cell.contentConfiguration = content;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSString *code = nil;
    if (indexPath.row > 0) code = self.languages[indexPath.row - 1];

    NSString *previous = CyanideLanguageOverride();
    if (previous == code || [previous isEqualToString:code]) return;
    // Keep the escape route readable in the language the user just left. The
    // alert translates its labels again when it appears, by then into the new
    // language; the zero-width space keeps this title from matching.
    NSString *revertTitle = [CyanideLocalized(@"Revert") stringByAppendingString:@"\u200B"];
    __weak typeof(self) weakSelf = self;
    UIAlertAction *revert = [UIAlertAction actionWithTitle:revertTitle
                                                style:UIAlertActionStyleCancel
                                              handler:^(UIAlertAction *_) {
        CyanideLanguageSetCode(previous);
        [weakSelf.tableView reloadData];
    }];
    CyanideLanguageSetCode(code);
    [self.tableView reloadData];

    UIAlertController *notice = [UIAlertController
        alertControllerWithTitle:@"Language changed"
                         message:@"Restart Cyanide to apply the new language."
                  preferredStyle:UIAlertControllerStyleAlert];
    [notice addAction:[UIAlertAction actionWithTitle:@"OK"
                                                style:UIAlertActionStyleDefault
                                              handler:^(UIAlertAction *_) {
        [weakSelf.navigationController popViewControllerAnimated:YES];
    }]];
    [notice addAction:revert];
    [self presentViewController:notice animated:YES completion:nil];
}

@end
