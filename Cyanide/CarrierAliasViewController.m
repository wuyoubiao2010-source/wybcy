//
//  CarrierAliasViewController.m
//  Cyanide
//

#import "CarrierAliasViewController.h"
#import "Localization/CyanideLanguage.h"
#import "tweaks/carrier_alias.h"

typedef NS_ENUM(NSInteger, CASection) { CASectionNames, CASectionAdd, CASectionCount };

@interface CarrierAliasViewController ()
@property (nonatomic, copy) NSArray<NSDictionary<NSString *, NSString *> *> *rules;
@property (nonatomic, copy) void (^onChange)(NSArray<NSDictionary *> *);
@end

@implementation CarrierAliasViewController

- (instancetype)initWithRules:(NSArray *)rules onChange:(void (^)(NSArray<NSDictionary *> *))onChange
{
    self = [super initWithStyle:UITableViewStyleInsetGrouped];
    if (self) {
        _rules = carrieralias_clean_rules(rules);
        _onChange = [onChange copy];
        self.title = @"Carrier Names";
    }
    return self;
}

// Every rule, then the carriers found on this device that have none.
- (NSArray<NSString *> *)carriers
{
    NSMutableArray<NSString *> *out = [NSMutableArray array];
    for (NSDictionary *rule in self.rules) [out addObject:rule[kCarrierAliasCarrier]];
    for (NSString *seen in carrieralias_seen_carriers()) {
        if (![self shownNameFor:seen]) [out addObject:seen];
    }
    return out;
}

- (NSString *)shownNameFor:(NSString *)carrier
{
    for (NSDictionary *rule in self.rules) {
        if (carrieralias_same_carrier(rule[kCarrierAliasCarrier], carrier)) return rule[kCarrierAliasShown];
    }
    return nil;
}

- (void)saveRules:(NSArray *)rules
{
    self.rules = carrieralias_clean_rules(rules);
    [self.tableView reloadData];
    if (self.onChange) self.onChange(self.rules);
}

- (void)removeCarrier:(NSString *)carrier
{
    [self saveRules:[self.rules filteredArrayUsingPredicate:
        [NSPredicate predicateWithBlock:^BOOL(NSDictionary *rule, NSDictionary *bindings) {
            return !carrieralias_same_carrier(rule[kCarrierAliasCarrier], carrier);
        }]]];
}

// carrier nil: ask for that name too.
- (void)editCarrier:(NSString *)carrier
{
    UIAlertController *ac =
        [UIAlertController alertControllerWithTitle:carrier ?: @"Add Carrier"
                                            message:carrier ? @"Show this carrier as:"
                                                            : @"Type the carrier's name as the status bar shows it, then the name to show instead."
                                     preferredStyle:UIAlertControllerStyleAlert];
    if (!carrier) {
        [ac addTextFieldWithConfigurationHandler:^(UITextField *field) {
            field.placeholder = @"Carrier name";
            field.autocorrectionType = UITextAutocorrectionTypeNo;
        }];
    }
    NSString *shown = carrier ? [self shownNameFor:carrier] : nil;
    [ac addTextFieldWithConfigurationHandler:^(UITextField *field) {
        field.placeholder = @"Name to show";
        field.text = shown;
        field.autocorrectionType = UITextAutocorrectionTypeNo;
        field.clearButtonMode = UITextFieldViewModeWhileEditing;
    }];
    __weak typeof(self) weakSelf = self;
    __weak UIAlertController *weakAlert = ac;
    [ac addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    if (shown) {
        [ac addAction:[UIAlertAction actionWithTitle:@"Use Real Name" style:UIAlertActionStyleDestructive
                                             handler:^(UIAlertAction *action) { [weakSelf removeCarrier:carrier]; }]];
    }
    [ac addAction:[UIAlertAction actionWithTitle:@"Save" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        NSDictionary *rule = @{ kCarrierAliasCarrier: carrier ?: (weakAlert.textFields.firstObject.text ?: @""),
                                kCarrierAliasShown: weakAlert.textFields.lastObject.text ?: @"" };
        if (carrieralias_clean_rules(@[rule]).count == 0) {
            [weakSelf showInvalidName];
            return;
        }
        [weakSelf saveRules:[weakSelf.rules arrayByAddingObject:rule]];
    }]];
    [self presentViewController:ac animated:YES completion:nil];
}

- (void)showInvalidName
{
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"Name Not Saved"
                                                                message:@"A name can't be empty or very long."
                                                         preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:ac animated:YES completion:nil];
}

#pragma mark - Table

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView { return CASectionCount; }

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return section == CASectionNames ? (NSInteger)self.carriers.count : 1;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
    return section == CASectionNames && self.carriers.count ? CyanideLocalized(@"Carriers") : nil;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section
{
    if (section != CASectionAdd) return nil;
    return carrieralias_seen_carriers().count
        ? CyanideLocalized(@"Tap a carrier to rename it. Run Cyanide to apply the changes.")
        : CyanideLocalized(@"Turn Carrier Alias on and run Cyanide once to find your carriers, or add one by name.");
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:nil];
    if (indexPath.section == CASectionAdd) {
        cell.textLabel.text = @"Add Carrier…";
        cell.textLabel.textColor = self.view.tintColor;
        return cell;
    }
    NSString *carrier = self.carriers[indexPath.row];
    NSString *shown = [self shownNameFor:carrier] ?: CyanideLocalized(@"Real name");
    CyanideDisplayVerbatim(^{
        cell.textLabel.text = carrier;
        cell.detailTextLabel.text = shown;
    });
    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    [self editCarrier:indexPath.section == CASectionAdd ? nil : self.carriers[indexPath.row]];
}

- (UISwipeActionsConfiguration *)tableView:(UITableView *)tableView
    trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.section != CASectionNames) return nil;
    NSString *carrier = self.carriers[indexPath.row];
    if (![self shownNameFor:carrier]) return nil;
    __weak typeof(self) weakSelf = self;
    UIContextualAction *remove =
        [UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:@"Remove"
                                              handler:^(UIContextualAction *action, UIView *view, void (^done)(BOOL)) {
            done(YES);
            [weakSelf removeCarrier:carrier];
        }];
    return [UISwipeActionsConfiguration configurationWithActions:@[remove]];
}

@end
