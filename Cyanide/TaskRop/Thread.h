//
//  Thread.h
//  Cyanide
//
//  Created by seo on 4/4/26.
//
//  Parts of this file adapt Terminus code, which remains under GPL-3.0.
//  Copyright (C) 2026 Terminus contributors. Adapted since 2026-12-26.
//  See Cyanide/terminus/NOTICE-Terminus.txt.
//

#import <stdbool.h>
#import <stdint.h>

#import "RemoteCall.h"

bool inject_guard_exception(uint64_t thread, uint64_t code);
// Un-arms a thread we armed. Returns true when the thread is verifiably NOT
// armed afterwards (cleared, or already unarmed); false when it could not be
// checked or the clear did not take (it may still carry our guard).
bool clear_guard_exception(uint64_t thread);
bool thread_get_state_wrapper(mach_port_t machThread, arm_thread_state64_internal *outState);
bool thread_set_state_wrapper(mach_port_t machThread, uint64_t threadAddr, arm_thread_state64_internal *state);
bool thread_resume_wrapper(mach_port_t machThread);
// Installs the signing keys and reads both back (F-10). false = a write did
// not land (or could not be verified): do not resume the thread to sign.
bool thread_set_pac_keys(uint64_t threadAddr, uint64_t keyA, uint64_t keyB);

// iOS 27 (Terminus) only. Sets ARM_MACHINE_THREAD_DISABLE_USER_JOP on the
// target thread so exception-reply/thread_set_state conversion applies raw
// pc/lr without a per-task JOP signature. No-op (true) on older builds.
bool thread_disable_user_jop(uint64_t threadAddr);
