import LeanVerify.Correctness
namespace LeanVerify
def ouroboros_cyclic_recoveryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ouroboros_cyclic_recoveryMint ouroboros_cyclic_recoveryInit 2 (2 * ouroboros_cyclic_recoveryUnitCostWei)).isSome = true := by decide
example : ouroboros_cyclic_recoveryMint { ouroboros_cyclic_recoveryInit with locked := 2 } 1 ouroboros_cyclic_recoveryUnitCostWei = none := by decide
example : ouroboros_cyclic_recoveryAcceptOwner ouroboros_cyclic_recoveryInit 0 = none := by decide
end LeanVerify
