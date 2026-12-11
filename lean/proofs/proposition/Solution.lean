-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Schatten.FractionalSchattenAlignmentRefutation

private theorem alhejjiKnill_wordProduct_eq {m : ℕ}
    (A : Bool → Matrix (Fin m) (Fin m) ℂ) (s : List Bool) :
    AlhejjiKnillSchattenAlignment.wordProduct A s =
      D5.S3.Observer.Hankel.WordHankelRealization.wordProduct A s := by
  induction s with
  | nil => rfl
  | cons b s ih => exact congrArg (fun M => A b * M) ih

private theorem alhejjiKnill_schattenNorm_eq {m : ℕ}
    (A : Matrix (Fin m) (Fin m) ℂ) (p : ℝ) :
    AlhejjiKnillSchattenAlignment.schattenNorm A p = schattenNorm A p := rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, D5.S3.Quantum.Schatten.FractionalSchattenAlignmentRefutation.claim,
    alhejjiKnill_wordProduct_eq, alhejjiKnill_schattenNorm_eq] using
    D5.S3.Quantum.Schatten.FractionalSchattenAlignmentRefutation.result
