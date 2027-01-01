import LeanAiryDerivation

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanAiryDerivation mod then
      logInfo m!"AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "C19_AIRY_AUDIT_PASS"

#check Ehrenfest.lattice_motion
#check Ehrenfest.packet_recurrence
#print axioms C19Airy.freeTruncation_airy_error
#print axioms C19Airy.periodicCubic_center_fixed
#print axioms C19Airy.packet_phase_substitution
#print axioms C19Airy.same_packet_tick_readout
#print axioms C19Airy.airyProfile_bright_at_origin
#print axioms C19Airy.unit_cubic_fixed_center
#print axioms C19Airy.native_parabolic_root
#print axioms C19Airy.witness_cutoff_match
#print axioms C19Airy.explicit_witness

#print axioms C19Airy.airyProfile_eq_tauCeti
#print axioms C19Airy.freeTruncation_tauCeti_error
#print axioms C19Airy.witness_tauCeti_match
#print axioms C19Airy.airyAi_bright_at_origin

run_cmd do
  let env ← getEnv
  let checks := [
    (``C19Airy.airyProfile_eq_tauCeti,
      [``C19Airy.truncatedAiry_tendsto, ``TauCeti.airyAi_cos_integral]),
    (``C19Airy.witness_tauCeti_match,
      [``C19Airy.witness_cutoff_match, ``C19Airy.airyProfile_eq_tauCeti])]
  for (root, deps) in checks do
    let mut seen : NameSet := {}
    let mut queue := [root]
    while !queue.isEmpty do
      let decl := queue.head!
      queue := queue.tail!
      if seen.contains decl then continue
      seen := seen.insert decl
      if let some info := env.find? decl then
        for k in info.getUsedConstantsAsSet do
          if !seen.contains k then queue := k :: queue
    for dep in deps do
      unless seen.contains dep do throwError "{root} missing independent target dependency {dep}"
    logInfo m!"Checked independent target dependencies of {root}"
