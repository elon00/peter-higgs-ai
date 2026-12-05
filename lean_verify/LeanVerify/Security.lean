import LeanVerify.Invariants
namespace LeanVerify
theorem peter_higgs_ai_curve_price_nonzero (supply : Nat) :
    peter_higgs_aiCurvePrice supply > 0 := by
  unfold peter_higgs_aiCurvePrice peter_higgs_aiInitialPrice
  omega

theorem peter_higgs_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : peter_higgs_aiDisburse st caller amt = none := by
  simp [peter_higgs_aiDisburse, hAuth]

theorem peter_higgs_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : peter_higgs_aiDisburse st caller amt = none := by
  unfold peter_higgs_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
