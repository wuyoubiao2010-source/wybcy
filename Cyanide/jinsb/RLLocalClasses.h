// RLLocalClasses.h - classes that a tweak uses as LOCAL objects of this app (values, collections, formatters).
// Every other class a tweak names (UIView, UIColor, NSBundle, NSNotificationCenter, ...) is SpringBoard's.
// Read by Bridge.m and by tools/tweak_asm.py (which only looks at the quoted words).
#define RL_LOCAL_CLASSES \
    "NSObject NSProxy NSString NSMutableString NSNumber NSValue NSDecimalNumber NSNull " \
    "NSArray NSMutableArray NSDictionary NSMutableDictionary NSSet NSMutableSet NSOrderedSet NSMutableOrderedSet NSCountedSet " \
    "NSHashTable NSMapTable NSPointerArray NSPointerFunctions NSEnumerator NSCache " \
    "NSData NSMutableData NSDate NSIndexSet NSMutableIndexSet NSIndexPath NSCharacterSet NSMutableCharacterSet NSUUID NSURL NSURLComponents NSURLQueryItem " \
    "NSMethodSignature NSInvocation NSException NSError NSAssertionHandler NSAutoreleasePool " \
    "NSThread NSLock NSRecursiveLock NSCondition NSConditionLock " \
    "NSScanner NSRegularExpression NSTextCheckingResult NSPredicate NSSortDescriptor NSExpression " \
    "NSJSONSerialization NSPropertyListSerialization NSKeyedArchiver NSKeyedUnarchiver " \
    "NSFormatter NSDateFormatter NSNumberFormatter NSByteCountFormatter NSDateComponentsFormatter NSISO8601DateFormatter NSRelativeDateTimeFormatter NSListFormatter NSMeasurementFormatter " \
    "NSCalendar NSDateComponents NSLocale NSTimeZone NSDateInterval NSMeasurement NSUnit"
