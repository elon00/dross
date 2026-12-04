import LeanVerify.Correctness
namespace LeanVerify
def drossInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (drossMint drossInit 2 (2 * drossUnitCostWei)).isSome = true := by decide
example : drossMint { drossInit with locked := 2 } 1 drossUnitCostWei = none := by decide
example : drossAcceptOwner drossInit 0 = none := by decide
end LeanVerify
