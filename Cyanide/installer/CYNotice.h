//
//  CYNotice.h
//  Cyanide
//
//  The one look for "this doesn't work here" on every screen: a card like the
//  table's own, a warning triangle at the left, readable text, links to tap.
//  Progress ("Loading…") is not a notice and stays plain text.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

// Triangle and text. With more than one paragraph the first is the headline.
// `text` is shown as given: localize it first. Only links take touches, so a
// row with this in it can still be tapped.
@interface CYNoticeView : UIView
- (instancetype)initWithText:(NSString *)text;
@end

// The same as a row.
UITableViewCell *CYNoticeCell(NSString *text);

// The same as a card above the first section; nil removes it.
void CYShowNotice(UITableView *table, NSString *_Nullable text);

// A tool's screen: what it is doing or has done, or why it can't. Setting one
// clears the other. `problem` shows itself as a notice at the top; `status` is
// for the screen to place. Both in English, as everywhere.
@interface CYToolTableViewController : UITableViewController
@property (nonatomic, copy, nullable) NSString *status;
@property (nonatomic, copy, nullable) NSString *problem;
@end

NS_ASSUME_NONNULL_END
