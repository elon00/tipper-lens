-- Grounded in tipper-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tipper_lensUnitCostWei : Nat := 100000
def tipper_lensMaxCap : Nat := 10000
def tipper_lensDecimals : Nat := 18
inductive TipperLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
