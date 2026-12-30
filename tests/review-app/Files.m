#import <Foundation/Foundation.h>
#include <assert.h>
#include <sys/stat.h>
#include <unistd.h>

@class FBAppContainer;
#include "entries.inc"

static NSString *fb_canonical_path(NSString *path) { return path.stringByStandardizingPath; }
static void fb_alert(id host, NSString *title, NSString *text) { abort(); }

// Drive debounce, worker and publication separately to force a stale completion.
static dispatch_block_t debounce;
static NSMutableArray *tasks;
#define dispatch_after(time, queue, block) (debounce = [block copy])
#define dispatch_async(queue, block) [tasks addObject:[block copy]]
static void step(void) {
    dispatch_block_t task = tasks.firstObject;
    assert(task);
    [tasks removeObjectAtIndex:0];
    task();
}
static NSString *const kSettingsFileBrowserShowHidden = @"fixture.showHidden";

@interface Browser : NSObject
@property NSString *path, *filter;
@property BOOL loadedViaRoot, searching, searchTruncated;
@property NSUInteger searchRequest;
@property NSArray *searchResults;
@property NSError *failure;
@end
@implementation Browser
- (void)updateBarButtons {}
- (void)applyFilter {}
- (BOOL)searchingSubfolders { return self.filter.length != 0; }
- (void)perform:(BOOL (^)(NSError **))op failureTitle:(NSString *)title {
    NSError *error = nil;
    BOOL ok = op(&error);
    assert(ok == !error);
    self.failure = error;
}
#include "clipboard.inc"
#include "search.inc"
@end

static void put(NSString *path, NSString *value) {
    assert([value writeToFile:path atomically:YES encoding:NSUTF8StringEncoding error:NULL]);
}

int main(void) { @autoreleasepool {
    tasks = [NSMutableArray array];
    NSFileManager *fm = NSFileManager.defaultManager;
    NSString *root = fm.currentDirectoryPath;
    Browser *browser = [Browser new];
    browser.path = [root stringByAppendingPathComponent:@"dest"];
    assert([fm createDirectoryAtPath:browser.path withIntermediateDirectories:NO attributes:nil error:NULL]);
    NSString *source = [root stringByAppendingPathComponent:@"report"];
    NSString *target = [browser.path stringByAppendingPathComponent:@"report"];
    put(source, @"original");
    for (NSNumber *cut in @[@YES, @NO]) {
        [browser setClipboard:fb_entry_at(root, @"report") cut:cut.boolValue];
        put(source, @"replacement");
        [browser paste];
        assert(browser.failure.code == EBUSY && ![fm fileExistsAtPath:target]);
        assert([[NSString stringWithContentsOfFile:source encoding:NSUTF8StringEncoding error:NULL] isEqual:@"replacement"]);
    }
    [browser setClipboard:fb_entry_at(root, @"report") cut:YES];
    assert([fm removeItemAtPath:source error:NULL]);
    assert([fm createDirectoryAtPath:source withIntermediateDirectories:NO attributes:nil error:NULL]);
    [browser paste];
    assert(browser.failure.code == EBUSY && [fm fileExistsAtPath:source] && ![fm fileExistsAtPath:target]);
    assert([fm removeItemAtPath:source error:NULL]);
    put(source, @"unchanged");
    [browser setClipboard:fb_entry_at(root, @"report") cut:NO];
    [browser paste];
    assert(!browser.failure && [fm fileExistsAtPath:source] && [fm fileExistsAtPath:target]);
    assert([fm removeItemAtPath:target error:NULL]);
    [browser setClipboard:fb_entry_at(root, @"report") cut:YES];
    [browser paste];
    assert(!browser.failure && ![fm fileExistsAtPath:source] && [fm fileExistsAtPath:target]);
    step();
    assert(!g_fb_clip_entry);

    browser.filter = @"report";
    [browser refreshSearch];
    debounce(); step(); step();
    assert(browser.searchResults.count == 1);
    [browser refreshSearch];
    debounce(); step(); // old result waiting to publish
    assert([fm moveItemAtPath:target toPath:[browser.path stringByAppendingPathComponent:@"renamed"] error:NULL]);
    [browser refreshSearch];
    step();
    assert(browser.searching && browser.searchResults == nil);
    debounce(); step(); step();
    assert(!browser.searchResults.count && !browser.searching && !browser.searchTruncated);
    assert([[browser emptySearchMessage] hasPrefix:@"No matches"]);
    put([browser.path stringByAppendingPathComponent:@"another"], @"second");
    [browser refreshSearch];
    debounce(); step(); step();
    assert(!browser.searchResults.count && browser.searchTruncated);
    assert([[browser emptySearchMessage] containsString:@"incomplete"]);
    [browser refreshSearch];
    browser.filter = @"";
    [browser refreshSearch];
    debounce();
    assert(!tasks.count && !browser.searching && !browser.searchTruncated);
} }
