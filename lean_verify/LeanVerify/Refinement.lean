import LeanVerify.Correctness
namespace LeanVerify
def reputex_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (reputex_lensMint reputex_lensInit 2 (2 * reputex_lensUnitCostWei)).isSome = true := by decide
example : reputex_lensMint { reputex_lensInit with locked := 2 } 1 reputex_lensUnitCostWei = none := by decide
example : reputex_lensAcceptOwner reputex_lensInit 0 = none := by decide
end LeanVerify
