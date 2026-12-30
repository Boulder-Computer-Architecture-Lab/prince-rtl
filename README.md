# PRINCE RTL Implementation

Contains an unrolled implementation of the PRINCE cipher.

This repository contains the following files:

```.
├── README.md
└── src
    ├── invmlayer.v     # Inverse M-layer
    ├── invsbox.v       # Inverse SBox
    ├── invshiftrows.v  # Inverse Shift Rows
    ├── invslayer.v     # Inverse SBox layer
    ├── mlayer.v        # M-layer
    ├── mprimelayer.v   # M'-layer
    ├── prince.sv       # Enc./dec. PRINCE core
    ├── prince_enc.sv   # Encryption-only PRINCE core
    ├── sbox.v          # SBox
    ├── shiftrows.v     # Shift Rows
    └── slayer.v        # SBox layer
```

## References

- Borghoff et al, "PRINCE – A Low-Latency Block Cipher for Pervasive Computing Applications", ASIACRYPT 2012
- lowRISC, "[OpenTitan](https://github.com/lowRISC/opentitan/blob/master/hw/ip/prim/rtl/prim_prince.sv)".
