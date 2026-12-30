#import <Foundation/Foundation.h>
#include <assert.h>
#include <errno.h>

typedef int FBFileIdentity;
#include "helpers.inc"
static NSDictionary *gStrings;
static NSArray *gPatterns;
#include "language.inc"

@interface UIBarButtonItem : NSObject
@property BOOL enabled;
@end
@implementation UIBarButtonItem @end

@interface Controls : NSObject
@property BOOL hidesBackButton, userInteractionEnabled;
@property NSArray *rightBarButtonItems;
@property UIBarButtonItem *leftBarButtonItem;
@end
@implementation Controls
- (void)reloadData {}
@end

@interface Editor : NSObject
@property Controls *tableView, *navigationItem;
@property PLDocument *doc;
@property id container;
@property NSArray *rows;
@property (copy) NSArray *unfilteredRows;
@property NSString *filter, *inputKey;
@property BOOL saving, isRoot;
@end
@implementation Editor
#include "rows.inc"
- (void)updateBarButtons {
#include "back.inc"
}
#include "busy.inc"
- (BOOL)ensureWritable { return YES; }
- (void)promptForKey:(NSString *)title initial:(NSString *)initial then:(void (^)(NSString *))then { then(self.inputKey); }
- (void)markDirty { self.doc.dirty = YES; [self reloadRows]; }
#include "edit.inc"
@end

static NSData *plist(id value) {
    return [NSPropertyListSerialization dataWithPropertyList:value format:NSPropertyListBinaryFormat_v1_0 options:0 error:NULL];
}

int main(int argc, char **argv) { @autoreleasepool {
    PLDocument *doc = [PLDocument new];
    NSData *old = plist(@{@"Data": @1, @"Daten": @2});
    assert([doc parseData:old error:NULL]);
    doc.dirty = YES;
    id original = doc.root;
    for (id scalar in @[@"changed", @123]) {
        NSString *message = nil;
        assert(![doc parseData:plist(scalar) error:&message] && message.length);
        assert(doc.root == original && doc.dirty && doc.original == old);
    }
    assert([doc parseData:plist(@[@1]) error:NULL] && !doc.dirty && [doc.root isKindOfClass:NSArray.class]);
    assert([pl_integer(@"9223372036854775807") isEqual:@(LLONG_MAX)]);
    assert([pl_integer(@"-9223372036854775808") isEqual:@(LLONG_MIN)]);
    for (NSString *bad in @[@"9223372036854775808", @"-9223372036854775809", @"1x", @"", @"1\0x"]) {
        assert(!pl_integer(bad) && !pl_convert(bad, PLTypeInteger));
    }
    NSNumber *large = @(ULLONG_MAX);
    assert(!pl_integer(large.stringValue) && pl_convert(large, PLTypeInteger) == large);
    assert(!pl_convert(@(0x1p63), PLTypeInteger));
    assert([pl_convert(@(-0x1p63), PLTypeInteger) isEqual:@(LLONG_MIN)]);

    Editor *editor = [Editor new];
    editor.navigationItem = [Controls new];
    editor.doc = doc;
    for (NSNumber *dirty in @[@YES, @NO]) {
        doc.dirty = dirty.boolValue;
        [editor setBusy:YES];
        assert(editor.navigationItem.hidesBackButton);
        [editor setBusy:NO];
        assert(!editor.navigationItem.hidesBackButton);
        editor.isRoot = YES;
        [editor updateBarButtons];
        assert(editor.navigationItem.hidesBackButton == doc.dirty);
        editor.isRoot = NO;
    }

    NSString *path = [@(argv[1]) stringByAppendingPathComponent:@"Localization-de.plist"];
    gStrings = [NSDictionary dictionaryWithContentsOfFile:path][@"strings"];
    editor.container = original;
    for (NSString *key in @[@"Data", @"Daten"]) {
        [editor setFilter:key];
        [editor reloadRows];
        assert(editor.rows.count == 1);
        id row = editor.rows.firstObject;
        CyanideDisplayVerbatim(^{
            assert([CyanideLocalized([editor labelForRow:row]) isEqual:key]);
            CyanideDisplayVerbatim(^{ assert([CyanideLocalized(@"Data") isEqual:@"Data"]); });
            assert([CyanideLocalized(@"Data") isEqual:@"Data"]);
        });
        assert([CyanideLocalized(@"Data") isEqual:@"Daten"]);
        assert([[editor valueForRow:row] isEqual:original[key]]);
    }
    editor.filter = @"";
    editor.inputKey = @"Third";
    [editor addItemOfType:PLTypeInteger];
    assert(editor.rows.count == 3);
    editor.inputKey = @"Fourth";
    [editor renameRow:@"Third"];
    assert([editor.rows containsObject:@"Fourth"] && ![editor.rows containsObject:@"Third"]);
    [editor deleteRow:@"Fourth"];
    assert(editor.rows.count == 2);

    NSMutableDictionary *dict = [NSMutableDictionary dictionary];
    for (int i = 0; i < 25000; i++) dict[[NSString stringWithFormat:@"key%d", i]] = @(i);
    editor.container = dict;
    editor.unfilteredRows = nil;
    [editor reloadRows];
    NSArray *cached = editor.unfilteredRows;
    assert(cached.count == 25000);
    for (NSString *query in @[@"x", @"xy", @"xyz"]) {
        editor.filter = query;
        double start = CFAbsoluteTimeGetCurrent();
        [editor reloadRows];
        printf("25k keys, cached filter %s: %.1f ms\n", query.UTF8String, (CFAbsoluteTimeGetCurrent()-start)*1000);
        assert(editor.unfilteredRows == cached && !editor.rows.count);
    }
    dict[@"key1"] = @"xyz";
    [editor reloadRows];
    assert([editor.rows isEqual:@[@"key1"]]);
} }
