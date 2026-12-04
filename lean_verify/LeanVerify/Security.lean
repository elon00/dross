import LeanVerify.Invariants
namespace LeanVerify
theorem dross_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : drossMint st amt val = none := by
  simp [drossMint, hLock]

theorem dross_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * drossUnitCostWei) : drossMint st amt val = none := by
  unfold drossMint
  simp [Nat.not_le_of_lt hUnder]

theorem dross_zero_owner_rejected (st : ContractState) :
    drossAcceptOwner st 0 = none := by
  simp [drossAcceptOwner]
end LeanVerify
