# Airy derivation stages

1. **Parabolic comparison profile.** Complete the cube in the finite Fourier integral. Bound both tails and pass to the oscillatory Airy profile. The resulting comparison is quantitative on each resolved position and time window.
2. **A normalizable C19 preparation and stationary center.** Multiply a torus aperture by the periodic cubic phase. Preserve its spectral power and apply the exact native Ehrenfest law to the same spectrum. Even power cancels the integrated group velocity.
3. **The resolved native lobe.** `explicit_witness` certifies one aperture at three equally spaced ticks. The aperture is flat on a central Fourier box, and its compact taper lies in a slightly larger box. The fixed scan includes the three translated reference-origin sites. The certified native amplitude error and two-sided Airy contrast place every measured maximum within the corresponding parabolic window. The three windows imply positive second difference.

## Red-team checks

- `native_parabolic_root` bounds the phase departure of the exact centered characteristic root. Three applications of the axial group-velocity bound account for the full C19 momentum vector.
- `witness_inside` includes the root error, the cubic sine-chart error and the transverse phase error from one aperture. `gain_shell_size` supplies a separate taper contribution and `explicit_cutoff_readout` supplies the Airy cutoff contribution.
- The stationary center is the normalized first moment of the native infinite-lattice intensity. Both readouts use `witnessPacket` and the same centered history.
- The fixed scan takes its maxima from native site intensities. The proof uses an analytic error bound across the scan and the finiteness of the scan to obtain actual maximizers.
- The certified cadence is 4096 · 10^60 ticks. The result concerns the free transverse branch and these three observations.

## Existing proof reuse

Ehrenfest provides the exact centered recurrence, Parseval normalization, literal first-moment identity and spectral group velocity. The Moshinsky derivation supplies a useful precedent for matching low-band Fourier measurements to a continuum comparison. Its finite periodic observations cannot directly certify the infinite-lattice Ehrenfest center used here.
