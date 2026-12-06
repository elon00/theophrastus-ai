import LeanVerify.Invariants
namespace LeanVerify
theorem theophrastus_ai_curve_price_nonzero (supply : Nat) :
    theophrastus_aiCurvePrice supply > 0 := by
  unfold theophrastus_aiCurvePrice theophrastus_aiInitialPrice
  omega

theorem theophrastus_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : theophrastus_aiDisburse st caller amt = none := by
  simp [theophrastus_aiDisburse, hAuth]

theorem theophrastus_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : theophrastus_aiDisburse st caller amt = none := by
  unfold theophrastus_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
