#import <Foundation/Foundation.h>
#include <assert.h>

static NSUInteger liveLinks, refreshes, reads;
#define CADisplayLink FixtureDisplayLink
@interface CADisplayLink : NSObject
@property NSInteger preferredFramesPerSecond;
@end
@implementation CADisplayLink
+ (instancetype)displayLinkWithTarget:(id)target selector:(SEL)sel { return [self new]; }
- (void)addToRunLoop:(NSRunLoop *)loop forMode:(NSString *)mode { liveLinks++; }
- (void)invalidate { liveLinks--; }
@end
@interface View : NSObject
@property id window;
@end
@implementation View
- (void)didMoveToWindow {}
@end
@interface LogView : View
@property CADisplayLink *displayLink;
@property BOOL followTail;
@end
@implementation LogView { BOOL _showsFile; }
- (void)tick {}
- (void)refreshLogTextForced:(BOOL)force { assert(force); refreshes++; }
#include "window.inc"
@end

static dispatch_block_t latest;
#define dispatch_after(time, queue, block) (latest = [block copy])
#define log_user(...) ((void)0)
static BOOL settings_run_in_flight(void) { return NO; }
enum { PackageQueueIntentNone, PackageInstallKindRepoTweak };
static NSString *const kSettingsQuickLoaderEnabled = @"loader";
@interface Package : NSObject
@property BOOL isInstalled, repoTweakUsesQuickLoader, warning;
@property NSInteger kind;
@property NSString *enabledKey;
@end
@implementation Package @end
static BOOL QueuePackageIsHideHomeBar(Package *p) { return p.warning; }

static NSArray *catalog;
@interface PackageCatalog : NSObject @end
@implementation PackageCatalog
+ (NSArray *)allPackages { reads++; return catalog; }
@end

@interface PackageQueue : NSObject
@property BOOL awaitingRunCompletion, isCommitting;
@property NSUInteger handoffGeneration;
@property NSMutableArray *installs, *queuedUninstalls;
@end
@implementation PackageQueue
+ (instancetype)sharedQueue {
    static PackageQueue *q;
    if (!q) q = [PackageQueue new];
    return q;
}
- (void)begin {
#include "timer.inc"
}
#include "complete.inc"
- (NSArray *)queuedInstallsFromCatalog:(NSArray *)items { assert(items == catalog); return self.installs; }
- (int)intentForPackage:(Package *)p {
    return [self.installs containsObject:p] || [self.queuedUninstalls containsObject:p];
}
@end

@interface Review : NSObject
@property BOOL queueIncludesHideHomeBar;
@property NSArray *sections;
@end
@implementation Review
#include "sections.inc"
@end

int main(void) { @autoreleasepool {
    LogView *view = [LogView new];
    view.followTail = YES;   // someone who scrolled up isn't pulled back down
    for (int i = 0; i < 5; i++) {
        view.window = [NSObject new];
        [view didMoveToWindow]; [view didMoveToWindow];
        assert(liveLinks == 1 && refreshes == i + 1);
        view.window = nil;
        [view didMoveToWindow];
        assert(!liveLinks && !view.displayLink);
    }
    PackageQueue *q = PackageQueue.sharedQueue;
    [q begin];
    dispatch_block_t first = latest;
    [q actionsDidComplete:nil];
    [q begin];
    first();
    assert(q.isCommitting && q.awaitingRunCompletion);
    latest();
    assert(!q.isCommitting && !q.awaitingRunCompletion);

    Package *a = [Package new], *b = [Package new], *c = [Package new];
    b.isInstalled = c.isInstalled = YES;
    catalog = @[a,b,c];
    q.installs = [@[a] mutableCopy];
    q.queuedUninstalls = [@[b] mutableCopy];
    Review *review = [Review new];
    [review rebuildSections];
    [q.installs removeAllObjects];
    [q.queuedUninstalls removeAllObjects];
    for (int i = 0; i < 100; i++) {
        assert([[review packagesForSection:0] isEqual:@[a]]);
        assert([[review packagesForSection:1] isEqual:@[b]]);
        assert([[review packagesForSection:2] isEqual:@[c]]);
    }
    assert(reads == 1);
    [review rebuildSections];
    assert(![review packagesForSection:0].count && [review packagesForSection:2].count == 2 && reads == 2);
    b.warning = YES;
    [q.queuedUninstalls addObject:b];
    [review rebuildSections];
    assert(review.queueIncludesHideHomeBar && ![review packagesForSection:2].count);
} }
