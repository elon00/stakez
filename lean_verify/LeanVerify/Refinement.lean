import LeanVerify.Correctness
namespace LeanVerify
def stakezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stakezMint stakezInit 2 (2 * stakezUnitCostWei)).isSome = true := by decide
example : stakezMint { stakezInit with locked := 2 } 1 stakezUnitCostWei = none := by decide
example : stakezAcceptOwner stakezInit 0 = none := by decide
end LeanVerify
