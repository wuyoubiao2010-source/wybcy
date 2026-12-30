// Stand-in for SystemStatusServer on the Mac. Name lookup as in
// -[STTelephonyStateProvider _internalQueue_setOperatorName:...] of 27.0.1:
// no case, no spaces, optional prefix match, last match wins, one pass.
#import <Foundation/Foundation.h>

@interface CTXPCServiceSubscriptionContext : NSObject
@property long long slotID;
+ (id)contextWithSlot:(long long)slot;
@end
@implementation CTXPCServiceSubscriptionContext
+ (id)contextWithSlot:(long long)slot { CTXPCServiceSubscriptionContext *c = [self new]; c.slotID = slot; return c; }
@end

@interface STMutableTelephonySubscriptionInfo : NSObject
@property (copy) NSString *operatorName;
@end
@implementation STMutableTelephonySubscriptionInfo
@end

@interface STTelephonySubscriptionContext : NSObject
@property (nonatomic, copy) NSArray *statusBarImages;
@property (nonatomic, copy) NSString *cachedCTOperatorName;
@property (nonatomic, strong) STMutableTelephonySubscriptionInfo *subscriptionInfo;
@end
@implementation STTelephonySubscriptionContext
- (instancetype)init { if ((self = [super init])) _subscriptionInfo = [STMutableTelephonySubscriptionInfo new]; return self; }
@end

@interface STTelephonyStateProvider : NSObject {
    dispatch_queue_t _internalQueue;
    STTelephonySubscriptionContext *_slot1SubscriptionContext, *_slot2SubscriptionContext;
}
@end
@implementation STTelephonyStateProvider
- (instancetype)init
{
    if ((self = [super init])) {
        _internalQueue = dispatch_queue_create("fake.telephony", DISPATCH_QUEUE_SERIAL);
        _slot1SubscriptionContext = [STTelephonySubscriptionContext new];
        _slot2SubscriptionContext = [STTelephonySubscriptionContext new];
    }
    return self;
}
- (STTelephonySubscriptionContext *)slot:(long long)n { return n == 1 ? _slot1SubscriptionContext : _slot2SubscriptionContext; }
- (void)setName:(NSString *)name in:(STTelephonySubscriptionContext *)ctx
{
    dispatch_assert_queue(_internalQueue);
    NSString *result = nil, *bare = [name stringByReplacingOccurrencesOfString:@" " withString:@""];
    for (NSDictionary *rule in ctx.statusBarImages) {
        NSString *carrier = [rule[@"CarrierName"] stringByReplacingOccurrencesOfString:@" " withString:@""];
        if (!carrier || !bare) continue;
        BOOL match = [rule[@"AllowPrefixMatching"] boolValue]
            ? [bare rangeOfString:carrier options:NSCaseInsensitiveSearch].location == 0
            : [bare compare:carrier options:NSCaseInsensitiveSearch] == NSOrderedSame;
        if (match) result = rule[@"StatusBarCarrierName"];
    }
    ctx.subscriptionInfo.operatorName = result ?: name;
}
- (void)operatorNameChanged:(CTXPCServiceSubscriptionContext *)sub name:(NSString *)name
{
    dispatch_async(_internalQueue, ^{
        [self slot:sub.slotID].cachedCTOperatorName = name;
        [self setName:name in:[self slot:sub.slotID]];
    });
}
// No StatusBarImages in the bundle: the list is left as it is.
- (void)operatorBundleChange:(id)sub { }
- (id)subscriptionInfoForSlot:(long long)slot { return [self slot:slot].subscriptionInfo; }
@end
