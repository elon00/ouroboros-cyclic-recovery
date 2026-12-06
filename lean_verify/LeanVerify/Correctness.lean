import LeanVerify.Security
namespace LeanVerify
theorem ouroboros_cyclic_recovery_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ouroboros_cyclic_recoveryMint st amt val = some st') :
    st'.totalSupply <= ouroboros_cyclic_recoveryMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ouroboros_cyclic_recoveryMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ouroboros_cyclic_recovery_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ouroboros_cyclic_recoveryMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ouroboros_cyclic_recoveryMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
