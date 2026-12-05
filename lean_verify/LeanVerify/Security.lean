import LeanVerify.Invariants
namespace LeanVerify
theorem gilles_brassard_ai_curve_price_nonzero (supply : Nat) :
    gilles_brassard_aiCurvePrice supply > 0 := by
  unfold gilles_brassard_aiCurvePrice gilles_brassard_aiInitialPrice
  omega

theorem gilles_brassard_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : gilles_brassard_aiDisburse st caller amt = none := by
  simp [gilles_brassard_aiDisburse, hAuth]

theorem gilles_brassard_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : gilles_brassard_aiDisburse st caller amt = none := by
  unfold gilles_brassard_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
