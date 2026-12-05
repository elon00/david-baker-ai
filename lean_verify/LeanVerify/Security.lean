import LeanVerify.Invariants
namespace LeanVerify
theorem david_baker_ai_curve_price_nonzero (supply : Nat) :
    david_baker_aiCurvePrice supply > 0 := by
  unfold david_baker_aiCurvePrice david_baker_aiInitialPrice
  omega

theorem david_baker_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : david_baker_aiDisburse st caller amt = none := by
  simp [david_baker_aiDisburse, hAuth]

theorem david_baker_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : david_baker_aiDisburse st caller amt = none := by
  unfold david_baker_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
