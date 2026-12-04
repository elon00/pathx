import LeanVerify.Correctness
namespace LeanVerify
def pathxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pathxMint pathxInit 2 (2 * pathxUnitCostWei)).isSome = true := by decide
example : pathxMint { pathxInit with locked := 2 } 1 pathxUnitCostWei = none := by decide
example : pathxAcceptOwner pathxInit 0 = none := by decide
end LeanVerify
