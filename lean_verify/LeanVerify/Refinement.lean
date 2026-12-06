import LeanVerify.Correctness
namespace LeanVerify
def tipper_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tipper_lensMint tipper_lensInit 2 (2 * tipper_lensUnitCostWei)).isSome = true := by decide
example : tipper_lensMint { tipper_lensInit with locked := 2 } 1 tipper_lensUnitCostWei = none := by decide
example : tipper_lensAcceptOwner tipper_lensInit 0 = none := by decide
end LeanVerify
