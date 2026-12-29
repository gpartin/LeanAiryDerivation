# Airy wave packets and the C19 Ehrenfest center

This formalization follows the free Airy profile of [Berry and Balazs, *Nonspreading wave packets*](https://doi.org/10.1119/1.11855). The explicit witness certifies the corresponding observation on the infinite C19 lattice.

## Results

- `freeTruncation_airy_error` completes the cube in the Fourier integral and bounds the cutoff error relative to a parabolically shifted oscillatory Airy profile. The profile uses the Fourier convention with the overall normalization omitted.
- `periodicCubic_center_fixed` applies Ehrenfest to a cubic-phase torus preparation. An aperture with even power and a finite first moment gives an exactly stationary intensity center at each committed tick. The phase changes the preparation while preserving spectral power. The explicit constant-aperture example has unit total intensity at every tick and a fixed center in all three directions.
- `packet_phase_substitution` bounds the change in every site amplitude when the exact centered C19 characteristic root is replaced by a comparison phase with a certified one-step error on the occupied spectrum.
- `same_packet_tick_readout` combines exact C19 evolution and the fixed center with a detector implication. If a single packet meets the profile error and detector coverage bounds and the Airy lobe clears the contrast budget at three equally spaced ticks, the three measured peak positions have positive second difference.

## Certified native witness

`explicit_witness` uses one smooth compact spectral aperture with even power and a periodic cubic phase. The C19 intensity center is exactly stationary on all three axes at every tick. On a fixed axial scan, the three intensity maxima at ticks 0, N and 2N have strictly positive second difference, where N = 4096 · 10^60. The large cadence comes from a conservative analytic scale choice.

The proof bounds the difference between the exact native Fourier readout and the truncated Airy comparison over the entire scan. The bounds cover native dispersion, the cubic sine-chart error, transverse dispersion, the finite integral cutoff, and the taper shell. The detector gain is the reciprocal comparison normalization and is common to all sites and ticks. The proof is scoped to the free transverse tangent of C19Core.

## Verification

Run `python -X utf8 verify.py` with the Lean toolchain from `lean-toolchain`. The audit loads the entire owner library and inspects every compiled owner declaration. Its foundation allowlist is `propext`, `Classical.choice`, and `Quot.sound`.

C19Core is pinned at `c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7`. Ehrenfest is pinned at `049346ea26f5c6586df445a10e1ab30d898239d9`. The derivation is analytical and uses no simulations.

## Research preprint

- [Published preprint v1.0](https://doi.org/10.5281/zenodo.25766904) and [concept DOI](https://doi.org/10.5281/zenodo.25766903).
- [Manuscript archive](paper/README.md).
- [LeanPool submission #1768](https://github.com/LeanPool/lean-pool/pull/1768) and [exact submitted source](https://github.com/gpartin/lean-pool/tree/f6d88ac18c3239cdce83b8aefd25cec467280fed). The submission was open and unmerged at preprint publication; it does not represent peer review or experimental confirmation.
