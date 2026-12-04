-- Grounded in dross (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def drossUnitCostWei : Nat := 1
def drossMaxCap : Nat := 10000
def drossDecimals : Nat := 9
inductive DrossErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
