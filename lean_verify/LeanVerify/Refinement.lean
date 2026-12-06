import LeanVerify.Correctness
namespace LeanVerify
def puncher_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (puncher_lensMint puncher_lensInit 2 (2 * puncher_lensUnitCostWei)).isSome = true := by decide
example : puncher_lensMint { puncher_lensInit with locked := 2 } 1 puncher_lensUnitCostWei = none := by decide
example : puncher_lensAcceptOwner puncher_lensInit 0 = none := by decide
end LeanVerify
