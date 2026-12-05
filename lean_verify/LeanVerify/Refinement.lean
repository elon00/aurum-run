import LeanVerify.Correctness
namespace LeanVerify
def aurum_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aurum_runMint aurum_runInit 2 (2 * aurum_runUnitCostWei)).isSome = true := by decide
example : aurum_runMint { aurum_runInit with locked := 2 } 1 aurum_runUnitCostWei = none := by decide
example : aurum_runAcceptOwner aurum_runInit 0 = none := by decide
end LeanVerify
