//
//  system_file_cache.h
//  Cyanide
//
//  Replaces the contents of a read-only system file in memory (the file
//  cache). The sealed system volume never changes: a restart brings the
//  original back. For data only (fonts, images); code is signed page by page.
//  Used by Font Overwrite.
//

#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, SystemFileCacheResult) {
    SystemFileCacheOK,
    SystemFileCacheUnreadable,
    SystemFileCacheTooLarge,          // the data doesn't fit
    SystemFileCacheNotMapped,
    SystemFileCacheNoObject,          // not found in Cyanide's memory map
    SystemFileCachePageNotWritable,   // stopped there; see stoppedAt
    SystemFileCacheNotSeen,           // written, but a new reader gets something else
};

// Replaces `path` with `data`, then zeros to the file's end. *stoppedAt: on a failure, the offset
// of the first byte not written. Needs kernel access; blocking, off-main.
SystemFileCacheResult system_file_cache_write(NSString *path, NSData *data, size_t *stoppedAt);
