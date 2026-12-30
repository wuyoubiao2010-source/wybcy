#import <Foundation/Foundation.h>

#import "ProcessTelemetry.h"

static int failures = 0;

static void expect(BOOL condition, const char *message)
{
    if (!condition) {
        fprintf(stderr, "FAIL: %s\n", message);
        ++failures;
    }
}

int main(int argc, char **argv)
{
    @autoreleasepool {
        if (argc != 3) {
            fprintf(stderr, "usage: test_parser <trace.atrc> <later.atrc>\n");
            return 2;
        }
        NSError *error = nil;
        NSURL *url = [NSURL fileURLWithPath:@(argv[1])];
        NSArray<CyanideProcessInfo *> *processes =
            [CyanideProcessTelemetry parseTraceAtURL:url error:&error];
        if (!processes) {
            fprintf(stderr, "parse failed: %s\n",
                    error.localizedDescription.UTF8String ?: "unknown");
            return 1;
        }

        expect(processes.count == 2, "two processes");
        if (processes.count == 2) {
            CyanideProcessInfo *app = processes[0];
            expect(app.pid == 123, "app pid");
            expect(app.uniquePID == 0x100000001ULL, "app unique pid");
            expect(app.parentPID == 1, "app parent pid");
            expect(app.uid == 501 && app.gid == 501, "app uid/gid");
            expect([app.name isEqualToString:@"DemoApp"], "app name");
            expect([app.executablePath isEqualToString:@"/Applications/Demo.app/Demo"],
                   "app executable path");
            expect(app.footprintBytes == 0x123456ULL, "app footprint");
            expect(app.maximumResidentBytes == 0x2468acULL, "app max resident");
            expect(app.suspendCount == 2, "app suspend count");
            expect(app.faults == 10 && app.pageIns == 20 && app.cowFaults == 30,
                   "app fault counters");
            expect(app.wasThrottled && !app.didThrottle, "app throttle flags");
            expect(app.latencyQoS == 5, "app latency qos");
            expect(app.terminatedUserTimeTicks == 1000, "app terminated user time");
            expect(app.terminatedSystemTimeTicks == 2000, "app terminated system time");
            expect(app.threadCount == 1, "app live thread count");
            expect(app.userTimeTicks == 1300, "app total user time");
            expect(app.systemTimeTicks == 2400, "app total system time");
            expect(app.threads.firstObject.name != nil &&
                   [app.threads.firstObject.name isEqualToString:@"worker"],
                   "thread name");
            expect(app.threads.firstObject.state == 4, "thread state");
            expect(app.threads.firstObject.basePriority == 31, "thread base priority");
            expect(app.threads.firstObject.scheduledPriority == 47,
                   "thread scheduled priority");
            expect(app.threads.firstObject.effectiveQoS == 5, "thread effective qos");
            expect(app.threads.firstObject.requestedQoS == 3, "thread requested qos");
            expect(app.threads.firstObject.ioTier == 1, "thread io tier");
            expect(app.io != nil, "io statistics present");
            expect(app.io.diskReadsCount == 100, "io disk reads count");
            expect(app.io.diskWritesBytes == 103, "io disk writes bytes");
            expect(app.io.priorityCounts.count == 4, "io priority count array");
            expect([app.io.priorityBytes.lastObject unsignedLongLongValue] == 111,
                   "io priority bytes");
            expect(app.io.metadataBytes == 119, "io metadata bytes");

            CyanideProcessInfo *daemon = processes[1];
            expect(daemon.pid == 200, "daemon pid");
            expect(daemon.parentPID == -1, "daemon parent pid absent");
            expect(daemon.uid == 0 && daemon.gid == 0, "daemon uid/gid");
            expect(daemon.executablePath == nil, "daemon executable path absent");
            expect(daemon.threadCount == 0, "daemon live thread count");
            expect(daemon.io == nil, "daemon io absent");
            expect([daemon.displayName isEqualToString:@"daemon"], "daemon display name");
        }
        NSArray<CyanideProcessInfo *> *older = [CyanideProcessTelemetry
            parseTraceAtURL:[NSURL fileURLWithPath:@(argv[1])] error:nil];
        NSArray<CyanideProcessInfo *> *newer = [CyanideProcessTelemetry
            parseTraceAtURL:[NSURL fileURLWithPath:@(argv[2])] error:nil];
        NSDictionary *cpu = CyanideProcessCPUPercent(older, newer);
        expect(older.firstObject.snapshotTicks == 5000, "snapshot time");
        expect([cpu[@(0x100000001)] doubleValue] == 150.0, "1500 ticks in 1000 are 150 percent");
        expect(cpu[@(0x100000002)] != nil && [cpu[@(0x100000002)] doubleValue] == 0, "idle process");
        expect(CyanideProcessCPUPercent(nil, newer).count == 0, "no CPU from one snapshot");
        expect(CyanideProcessCPUPercent(newer, older).count == 0, "no CPU backwards");
        CyanideSystemUsageSampler *sampler = [CyanideSystemUsageSampler new];
        expect(![sampler sample].haveCPU, "first usage sample has no CPU");
        usleep(300 * 1000);
        CyanideSystemUsage usage = [sampler sample];
        expect(usage.haveCPU && usage.cpuFraction >= 0 && usage.cpuFraction <= 1, "CPU usage in range");
        expect(usage.usedMemoryBytes > 0, "used memory");
        if (failures == 0) printf("ok  CyanideProcessTelemetry parser\n");
        return failures ? 1 : 0;
    }
}
