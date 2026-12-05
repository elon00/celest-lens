import LeanVerify.Correctness
namespace LeanVerify
def celest_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (celest_lensMint celest_lensInit 2 (2 * celest_lensUnitCostWei)).isSome = true := by decide
example : celest_lensMint { celest_lensInit with locked := 2 } 1 celest_lensUnitCostWei = none := by decide
example : celest_lensAcceptOwner celest_lensInit 0 = none := by decide
end LeanVerify
