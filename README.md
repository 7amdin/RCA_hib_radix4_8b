# Hybrid Radix-4 8×8-bit Multiplier (`RCA_hib_radix4_8b`)

An 8-bit × 8-bit unsigned multiplier built from radix-4 (2-bits-at-a-time) partial-product generators and a ripple-carry-adder (RCA) tree made of custom "hybrid" XOR/mux-based adder cells, rather than conventional gate-level full adders. This style of design — common in VLSI low-power/low-delay arithmetic — trades the regularity of a textbook array multiplier for fewer adder stages and simplified logic per cell.

## Top-level entity

`RCA_hib_radix4_8b`

| Port | Dir | Width | Description           |
|------|-----|-------|------------------------|
| `A`  | in  | 8     | Multiplicand           |
| `B`  | in  | 8     | Multiplier             |
| `S`  | out | 16    | 16-bit product `A * B` |

## Building blocks

**2-bit partial-product cells** — each consumes a 2-bit slice of `A` against the full 8-bit `B` (or a 2-bit slice of each) and produces a partial product, with logic specialized to the sign/structure of that operand pair:
- `multtipo1` — both 2-bit operand slices, base case.
- `multtipo2a` / `multtipo2b` — variants used for the boundary slices needing different correction terms.
- `multtipo3` — variant for the most-significant 2-bit slice.

**Hybrid adder cells** — 2-bit-wide adders implemented with XOR trees and multiplexers instead of classic AND/OR full-adder gates:
- `hib_halfadder_xor` — 2-bit half adder (no carry-in).
- `hib_fulladder_xor` — 2-bit full adder (with carry-in/out).
- `hib_bitsadder_xor`, `hib_bitsadder_npp_xor` — additional 2-bit adder variants for specific bit-position/sign combinations encountered in the partial-product tree.

**Partial-product assembly:**
- `operando1hibm2` — combines four 2-bit slices of `B` against a 2-bit slice of `A` into a 10-bit partial product, used for the lower three 2-bit slices of `A`.
- `operando2hibm2` — same idea, used for the most-significant 2-bit slice of `A`, producing a wider (14-bit) partial product since it covers the largest place value.

## How it works

1. `A` is split into four 2-bit slices; each slice is multiplied against all of `B` using the `operando1hibm2` / `operando2hibm2` blocks (built from the `multtipoX` partial-product cells).
2. The four resulting partial products (`W0`–`W3`) are added together through a tree of hybrid half/full adders (`stage_4RCA` … `stage_18RCA`), each properly shifted according to its 2-bit place value, with carries rippling between stages.
3. The final 16-bit sum is the product `S`.

## Why "hybrid radix-4"

Working 2 bits at a time (radix-4) halves the number of partial products and adder stages compared to a standard radix-2 (1-bit-at-a-time) multiplier, while the custom XOR/mux-based ("hybrid") adder cells reduce gate count and critical path per stage — a common technique explored in VLSI arithmetic-unit coursework for area/delay/power trade-off analysis.
