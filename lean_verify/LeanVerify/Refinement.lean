import LeanVerify.Correctness
namespace LeanVerify
def ur_universal_cobotInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ur_universal_cobotMint ur_universal_cobotInit 2 (2 * ur_universal_cobotUnitCostWei)).isSome = true := by decide
example : ur_universal_cobotMint { ur_universal_cobotInit with locked := 2 } 1 ur_universal_cobotUnitCostWei = none := by decide
example : ur_universal_cobotAcceptOwner ur_universal_cobotInit 0 = none := by decide
end LeanVerify
