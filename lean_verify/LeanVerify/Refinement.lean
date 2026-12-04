import LeanVerify.Correctness
namespace LeanVerify
def deftInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (deftMint deftInit 2 (2 * deftUnitCostWei)).isSome = true := by decide
example : deftMint { deftInit with locked := 2 } 1 deftUnitCostWei = none := by decide
example : deftAcceptOwner deftInit 0 = none := by decide
end LeanVerify
