// ptrauth.h replacement
#include <stdbool.h>
#include <stdint.h>

extern bool gIsPACSupported;

static uint64_t __attribute((naked)) __xpaci(uint64_t a)
{
    asm(".long        0xDAC143E0"); // XPACI X0
    asm("ret");
}

static uint64_t xpaci(uint64_t a)
{
    if(!gIsPACSupported)    return a;
    
    // If a looks like a non-pac'd pointer just return it
    if ((a & 0xFFFFFF0000000000) == 0xFFFFFF0000000000)
    {
        return a;
    }
    
    return __xpaci(a);
}

// ---------------------------------------------------------------------------
// Kernel data pointers on MTE devices (iPhone18,x / iPad17,x+).
//
// iOS 27 wide-VA kernels (42-bit) keep the logical MTE tag in the low nibble
// of the top byte (bits 59:56). Raw pointers read from kernel memory can also
// carry PAC/sign bits in bits 63:60. Canonicalize a check pointer by masking
// the low 42 VA bits and sign-extending; for an access pointer preserve the
// raw tag nibble. Do not run XPACI on an already tagged wide-VA pointer:
// masking the low 42 bits already drops the PAC signature.
// ---------------------------------------------------------------------------
extern bool gKernelUsesMTE;

#define KPTR_MTE_TAG_MASK 0x0F00000000000000ULL
#define KPTR_WIDE_VA_MASK 0x3FFFFFFFFFFULL
#define KPTR_WIDE_SIGN_BIT (1ULL << 41)
#define KPTR_WIDE_SIGN_EXTEND 0xFFFFFC0000000000ULL

static inline uint64_t kptr_wide_normalize(uint64_t raw)
{
    uint64_t value = raw & KPTR_WIDE_VA_MASK;
    if (value & KPTR_WIDE_SIGN_BIT) value |= KPTR_WIDE_SIGN_EXTEND;
    return value;
}

static inline uint64_t kptr_strip(uint64_t raw)
{
    if (!raw) return 0;
    if (!gKernelUsesMTE) return xpaci(raw);
    uint64_t canonical = kptr_wide_normalize(raw);
    return (canonical & ~KPTR_MTE_TAG_MASK) | (raw & KPTR_MTE_TAG_MASK);
}

static inline uint64_t kptr_untag_for_range_check(uint64_t addr)
{
    if (!gKernelUsesMTE || !addr) return addr;
    return kptr_wide_normalize(addr);
}
