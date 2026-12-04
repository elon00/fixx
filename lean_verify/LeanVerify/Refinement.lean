import LeanVerify.Correctness
namespace LeanVerify
def fixxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fixxMint fixxInit 2 (2 * fixxUnitCostWei)).isSome = true := by decide
example : fixxMint { fixxInit with locked := 2 } 1 fixxUnitCostWei = none := by decide
example : fixxAcceptOwner fixxInit 0 = none := by decide
end LeanVerify
