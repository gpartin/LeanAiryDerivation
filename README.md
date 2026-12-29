# Airy wave packets and the C19 Ehrenfest center

This formalization follows the free Airy profile of [Berry and Balazs, *Nonspreading wave packets*](https://doi.org/10.1119/1.11855). It is an in-progress derivation of the corresponding observation on the infinite C19 lattice.

## Results

- `freeTruncation_airy_error` completes the cube in the Fourier integral and bounds the cutoff error relative to a parabolically shifted oscillatory Airy profile. The profile uses the Fourier convention with the overall normalization omitted.
- `periodicCubic_center_fixed` applies Ehrenfest to a cubic-phase torus preparation. An aperture with even power and a finite first moment gives an exactly stationary intensity center at each committed tick. The phase changes the preparation while preserving spectral power. The explicit constant-aperture example has unit total intensity at every tick and a fixed center in all three directions.
- `packet_phase_substitution` bounds the change in every site amplitude when the exact centered C19 characteristic root is replaced by a comparison phase with a certified one-step error on the occupied spectrum.
- `same_packet_tick_readout` combines exact C19 evolution and the fixed center with a detector implication. If a single packet meets the profile error and detector coverage bounds and the Airy lobe clears the contrast budget at three equally spaced ticks, the three measured peak positions have positive second difference.

## Remaining obligation

Construct one explicit smooth aperture and certify its site-amplitude and lobe-contrast budgets over the same native detector windows. The continuum Airy integral supplies the comparison shape. The native detector theorem exposes the one-packet hypotheses rather than assuming that the ideal oscillatory Airy profile is a normalizable C19 packet. The branch is the free transverse tangent of the C19Core action.

## Verification

Run `python -X utf8 verify.py` with the Lean toolchain from `lean-toolchain`. The audit loads the entire owner library and inspects every compiled owner declaration. Its foundation allowlist is `propext`, `Classical.choice`, and `Quot.sound`.

C19Core is pinned at `c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7`. Ehrenfest is pinned at `049346ea26f5c6586df445a10e1ab30d898239d9`. The derivation is analytical and uses no simulations.
