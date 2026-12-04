import LeanVerify.Correctness
namespace LeanVerify
def guilderInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (guilderMint guilderInit 2 (2 * guilderUnitCostWei)).isSome = true := by decide
example : guilderMint { guilderInit with locked := 2 } 1 guilderUnitCostWei = none := by decide
example : guilderAcceptOwner guilderInit 0 = none := by decide
end LeanVerify
