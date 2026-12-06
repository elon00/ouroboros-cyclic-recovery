import LeanVerify.Invariants
namespace LeanVerify
theorem ouroboros_cyclic_recovery_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ouroboros_cyclic_recoveryMint st amt val = none := by
  simp [ouroboros_cyclic_recoveryMint, hLock]

theorem ouroboros_cyclic_recovery_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ouroboros_cyclic_recoveryUnitCostWei) : ouroboros_cyclic_recoveryMint st amt val = none := by
  unfold ouroboros_cyclic_recoveryMint
  simp [Nat.not_le_of_lt hUnder]

theorem ouroboros_cyclic_recovery_zero_owner_rejected (st : ContractState) :
    ouroboros_cyclic_recoveryAcceptOwner st 0 = none := by
  simp [ouroboros_cyclic_recoveryAcceptOwner]
end LeanVerify
