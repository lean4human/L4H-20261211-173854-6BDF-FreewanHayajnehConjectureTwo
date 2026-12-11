-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Matrix.FreewanHayajnehConjectureRefutation

open scoped BigOperators ComplexOrder MatrixOrder
open D5.S3.Quantum.Matrix.SpectralPower (mpow)
open D5.S3.Quantum.Matrix.SpectralGeometricLogEuclideanRefutation (wgm)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Matrix.FreewanHayajnehConjectureRefutation.result
  intro n m hm A B hA hB t ht0 ht1 r hr p hp N
  let targetNorm : FreewanHayajnehUINorm n :=
    { N := N.N
      nonneg := N.nonneg
      eq_zero_iff := N.eq_zero_iff
      add_le := N.add_le
      smul_eq := N.smul_eq
      unitary_invariant := fun U V X =>
        N.unitary_invariant U.val V.val X U.property V.property }
  simpa only [FreewanHayajnehMatrixPower, FreewanHayajnehWeightedMean, mpow, wgm,
    targetNorm] using h n m hm A B hA hB t ht0 ht1 r hr p hp targetNorm
