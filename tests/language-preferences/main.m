#import "CyanideLanguage.h"
#import <assert.h>

int main(void) {
    @autoreleasepool {
        // This standalone executable has its own defaults domain.
        NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
        NSString *key = CyanideLanguagePreferenceKey;
        id original = [defaults objectForKey:key];
        for (id bad in @[@"", @"unknown", @12, @[@"de"], @{@"lang": @"fr"}]) {
            [defaults setObject:bad forKey:key];
            assert(CyanideLanguageOverride() == nil);
            assert([CyanideLanguageDisplayName() containsString:CyanideLanguageNativeName(CyanideLanguageSystemCode())]);
        }
        for (NSString *code in CyanideLanguageSupportedCodes()) {
            CyanideLanguageSetCode(code);
            assert([CyanideLanguageOverride() isEqual:code]);
            CyanideLanguageSetCode(@"unknown");
            assert([CyanideLanguageCurrentCode() isEqual:code]);
            assert([CyanideLanguageOverride() isEqual:code]);
        }
        CyanideLanguageSetCode(nil);
        assert(!CyanideLanguageOverride());
        assert([CyanideLanguageCurrentCode() isEqual:CyanideLanguageSystemCode()]);
        if (original) [defaults setObject:original forKey:key];
    }
}
