import LeanVerify.Correctness
namespace LeanVerify
def inferxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (inferxMint inferxInit 2 (2 * inferxUnitCostWei)).isSome = true := by decide
example : inferxMint { inferxInit with locked := 2 } 1 inferxUnitCostWei = none := by decide
example : inferxAcceptOwner inferxInit 0 = none := by decide
end LeanVerify
