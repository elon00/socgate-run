import LeanVerify.Correctness
namespace LeanVerify
def socgate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (socgate_runMint socgate_runInit 2 (2 * socgate_runUnitCostWei)).isSome = true := by decide
example : socgate_runMint { socgate_runInit with locked := 2 } 1 socgate_runUnitCostWei = none := by decide
example : socgate_runAcceptOwner socgate_runInit 0 = none := by decide
end LeanVerify
