-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Information.KirkwoodDiracSLDRefutation

open D5.S3.Quantum.Information
open D5.S3.Quantum.Information.KirkwoodDiracSLDRefutation.SprietKirkwoodDiracSLD

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  have qfi_normalization (x : ℝ) : 4 * ((1 / 4) * x) = x := by ring
  simpa only [wishpool_target_prop, SprietKDReal.IsKDReal, SprietKDReal.symbolLeft,
    SprietKDReal.IsSLD, SprietKDReal.qfi, claim, IsKDReal, symbolLeft,
    SLDSpectralEnergy.IsDensity, FisherDiscord.Defs.IsSLD, FisherDiscord.Defs.fisherSLD,
    qfi_normalization] using result
