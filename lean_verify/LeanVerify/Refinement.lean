import LeanVerify.Correctness
namespace LeanVerify
def markkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (markkMint markkInit 2 (2 * markkUnitCostWei)).isSome = true := by decide
example : markkMint { markkInit with locked := 2 } 1 markkUnitCostWei = none := by decide
example : markkAcceptOwner markkInit 0 = none := by decide
end LeanVerify
