import LeanVerify.Invariants
namespace LeanVerify
theorem steven_weinberg_ai_curve_price_nonzero (supply : Nat) :
    steven_weinberg_aiCurvePrice supply > 0 := by
  unfold steven_weinberg_aiCurvePrice steven_weinberg_aiInitialPrice
  omega

theorem steven_weinberg_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : steven_weinberg_aiDisburse st caller amt = none := by
  simp [steven_weinberg_aiDisburse, hAuth]

theorem steven_weinberg_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : steven_weinberg_aiDisburse st caller amt = none := by
  unfold steven_weinberg_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
