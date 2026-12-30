#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT NSErrorDomain const CyanideProcessTelemetryErrorDomain;

typedef NS_ENUM(NSInteger, CyanideProcessTelemetryError) {
    CyanideProcessTelemetryErrorNoTrace = 1,
    CyanideProcessTelemetryErrorMalformedTrace = 2,
    CyanideProcessTelemetryErrorCaptureUnavailable = 3,
    CyanideProcessTelemetryErrorCaptureRejected = 4,
    CyanideProcessTelemetryErrorCaptureTimedOut = 5,
    CyanideProcessTelemetryErrorMetricsUnavailable = 6,
};

// One live thread from a stackshot. Time values are mach absolute-time ticks.
@interface CyanideProcessThread : NSObject
@property (nonatomic, readonly) uint64_t threadID;
@property (nonatomic, copy, readonly, nullable) NSString *name;
@property (nonatomic, readonly) uint64_t waitEvent;
@property (nonatomic, readonly) uint64_t totalSystemCalls;
@property (nonatomic, readonly) uint64_t userTimeTicks;
@property (nonatomic, readonly) uint64_t systemTimeTicks;
@property (nonatomic, readonly) uint32_t state;
@property (nonatomic, readonly) int16_t basePriority;
@property (nonatomic, readonly) int16_t scheduledPriority;
@property (nonatomic, readonly) uint8_t effectiveQoS;
@property (nonatomic, readonly) uint8_t requestedQoS;
@property (nonatomic, readonly) uint8_t requestedQoSOverride;
@property (nonatomic, readonly) uint8_t ioTier;
@end

// Cumulative I/O counters from a stackshot, in operations and bytes.
@interface CyanideProcessIO : NSObject
@property (nonatomic, readonly) uint64_t diskReadsCount, diskReadsBytes;
@property (nonatomic, readonly) uint64_t diskWritesCount, diskWritesBytes;
@property (nonatomic, copy, readonly) NSArray<NSNumber *> *priorityCounts;
@property (nonatomic, copy, readonly) NSArray<NSNumber *> *priorityBytes;
@property (nonatomic, readonly) uint64_t pagingCount, pagingBytes;
@property (nonatomic, readonly) uint64_t nonPagingCount, nonPagingBytes;
@property (nonatomic, readonly) uint64_t dataCount, dataBytes;
@property (nonatomic, readonly) uint64_t metadataCount, metadataBytes;
@end

// A userspace snapshot of one task. No kernel memory is read to build this.
@interface CyanideProcessInfo : NSObject
@property (nonatomic, readonly) uint64_t uniquePID;
@property (nonatomic, readonly) int32_t pid;
@property (nonatomic, readonly) int32_t parentPID; // -1 when the trace does not carry it
@property (nonatomic, readonly) uint32_t uid;
@property (nonatomic, readonly) uint32_t gid;
@property (nonatomic, copy, readonly) NSString *name;
@property (nonatomic, copy, readonly, nullable) NSString *executablePath;
@property (nonatomic, copy, readonly, nullable) NSUUID *executableUUID;
@property (nonatomic, readonly) uint64_t startTimeSeconds;
@property (nonatomic, readonly) uint64_t footprintBytes;
@property (nonatomic, readonly) uint64_t maximumResidentBytes;
@property (nonatomic, readonly) uint32_t suspendCount;
@property (nonatomic, readonly) uint32_t faults;
@property (nonatomic, readonly) uint32_t pageIns;
@property (nonatomic, readonly) uint32_t cowFaults;
@property (nonatomic, readonly) BOOL wasThrottled;
@property (nonatomic, readonly) BOOL didThrottle;
@property (nonatomic, readonly) uint32_t latencyQoS;
@property (nonatomic, readonly) uint64_t terminatedUserTimeTicks;
@property (nonatomic, readonly) uint64_t terminatedSystemTimeTicks;
@property (nonatomic, copy, readonly) NSArray<CyanideProcessThread *> *threads;
@property (nonatomic, readonly, nullable) CyanideProcessIO *io;
@property (nonatomic, readonly) NSUInteger threadCount;
@property (nonatomic, readonly) uint64_t userTimeTicks;
@property (nonatomic, readonly) uint64_t systemTimeTicks;
// When the kernel took this snapshot, in the same ticks as the CPU times.
@property (nonatomic, readonly) uint64_t snapshotTicks;
@property (nonatomic, copy, readonly) NSString *displayName;
@end

// CPU use between two snapshots, by uniquePID, in percent of one core (like
// top: a process busy on two cores shows 200). Processes missing from either
// snapshot are left out.
FOUNDATION_EXPORT NSDictionary<NSNumber *, NSNumber *> *CyanideProcessCPUPercent(
    NSArray<CyanideProcessInfo *> * _Nullable previous, NSArray<CyanideProcessInfo *> *current);

@interface CyanideProcessTrace : NSObject
@property (nonatomic, readonly) NSDate *capturedAt;
@property (nonatomic, readonly) NSArray<CyanideProcessInfo *> *processes;
@property (nonatomic, copy, readonly, nullable) NSString *tracePath;
@end

@interface CyanideProcessMetricSample : NSObject
@property (nonatomic, copy, readonly) NSString *tag;
@property (nonatomic, copy, readonly) NSString *displayName;
@property (nonatomic, readonly) double value;
@property (nonatomic, copy, readonly) NSString *unit;
@property (nonatomic, readonly) BOOL cumulative;
@end

@interface CyanideProcessMetricSection : NSObject
@property (nonatomic, copy, readonly) NSString *identifier;
@property (nonatomic, copy, readonly) NSString *title;
@property (nonatomic, copy, readonly) NSArray<CyanideProcessMetricSample *> *samples;
@end

typedef struct {
    uint64_t usedMemoryBytes;
    double cpuFraction;
    BOOL haveCPU;
} CyanideSystemUsage;

@interface CyanideSystemUsageSampler : NSObject
// Call on one serial queue. The first call has haveCPU=NO; later calls report
// the fraction of CPU time consumed since the previous sample.
- (CyanideSystemUsage)sample;
@end

@interface CyanideProcessTelemetry : NSObject

// Synchronously parses a MetricMeasurement ATRC trace. Foundation only, no
// private-framework calls and no kernel access.
+ (nullable NSArray<CyanideProcessInfo *> *)parseTraceAtURL:(NSURL *)url
                                                      error:(NSError * _Nullable * _Nullable)error;
+ (nullable NSArray<CyanideProcessInfo *> *)parseTraceData:(NSData *)data
                                                     error:(NSError * _Nullable * _Nullable)error;

// Captures one system-wide performance-trace snapshot. Completion is delivered
// on the main queue. Only one capture may be in flight at a time.
+ (void)captureSnapshotWithCompletion:
    (void (^)(CyanideProcessTrace * _Nullable trace, NSError * _Nullable error))completion;

// Requests the private MetricMeasurement per-process live metrics. Completion is
// delivered on the main queue. This is user-space telemetry, not kernel R/W.
+ (void)sampleLiveMetricsForPID:(int32_t)pid
                    completion:
    (void (^)(NSArray<CyanideProcessMetricSection *> * _Nullable sections,
              NSError * _Nullable error))completion;

// Reads system RAM and CPU usage from Mach host statistics.
+ (CyanideSystemUsage)systemUsage;

@end

NS_ASSUME_NONNULL_END
