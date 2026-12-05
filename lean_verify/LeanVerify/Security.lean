import LeanVerify.Invariants
namespace LeanVerify
theorem barbara_mcclintock_ai_curve_price_nonzero (supply : Nat) :
    barbara_mcclintock_aiCurvePrice supply > 0 := by
  unfold barbara_mcclintock_aiCurvePrice barbara_mcclintock_aiInitialPrice
  omega

theorem barbara_mcclintock_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : barbara_mcclintock_aiDisburse st caller amt = none := by
  simp [barbara_mcclintock_aiDisburse, hAuth]

theorem barbara_mcclintock_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : barbara_mcclintock_aiDisburse st caller amt = none := by
  unfold barbara_mcclintock_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
