import LeanVerify.Correctness
namespace LeanVerify
def scoutInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (scoutMint scoutInit 2 (2 * scoutUnitCostWei)).isSome = true := by decide
example : scoutMint { scoutInit with locked := 2 } 1 scoutUnitCostWei = none := by decide
example : scoutAcceptOwner scoutInit 0 = none := by decide
end LeanVerify
