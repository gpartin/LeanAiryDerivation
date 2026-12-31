# LeanPool acceptance and owner parity

The [LeanPool PR #1768](https://github.com/LeanPool/lean-pool/pull/1768) was merged on December 31, 2026 at 20:45 UTC.

- [Immutable accepted source tree](https://github.com/LeanPool/lean-pool/tree/da266647343fef24afa636adace7e0e2ff1b2c6f/LeanPool/C19Airy)
- [Exact accepted PR head and maintainer patch](https://github.com/LeanPool/lean-pool/commit/f6d88ac18c3239cdce83b8aefd25cec467280fed)
- [Historical owner proof at first-edition publication](https://github.com/gpartin/LeanAiryDerivation/tree/fc6ebb883a2912835c0bf1161ee4070dd4468fab)
- [Immutable preprint v1.0](https://doi.org/10.5281/zenodo.25766904)

## Scope and parity

Maintainer Vasily Ilin changed exactly the proof of `kernel_real_zero` in `Profile.lean`: `ring` became `simp only [zero_mul, add_zero]`. This proves the existing identical equality without tactic-output noise; no statement, parameter, hypothesis or owner public interface changed. The preparation and witness still establish a finite-aperture free transverse packet, exactly stationary intensity center, and positive peak-coordinate second difference on a fixed three-tick detector scan. It is not physical material acceleration or a measured experiment. The current owner build keeps Lean 4.37.0 and the existing Core/Ehrenfest pins.

The preprint and its original three byte-identical archive files remain immutable; the proof refactor does not change its principal scientific claims or require a new concept or version DOI. This is formal LeanPool acceptance, not journal peer review or experimental confirmation.

## Attribution and licensing

Original owner code remains MIT-licensed as documented in [LICENSE](LICENSE). The backported maintainer contributions by Vasily Ilin originate in the accepted LeanPool Apache-2.0 source. Their source revisions are linked above, and the [Apache-2.0 license](LICENSES/Apache-2.0.txt) applies to those contributions. Modified proof files retain the original attribution and carry a backport notice. LeanPool-specific challenge scaffolding, generated imports, broad formatting-only edits and private-visibility changes are not copied into the independent owner package.
