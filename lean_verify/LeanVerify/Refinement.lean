import LeanVerify.Correctness
namespace LeanVerify
def syndicInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (syndicMint syndicInit 2 (2 * syndicUnitCostWei)).isSome = true := by decide
example : syndicMint { syndicInit with locked := 2 } 1 syndicUnitCostWei = none := by decide
example : syndicAcceptOwner syndicInit 0 = none := by decide
end LeanVerify
