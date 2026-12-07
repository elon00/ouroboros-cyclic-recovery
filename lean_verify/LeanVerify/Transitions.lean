import LeanVerify.State
namespace LeanVerify
def ouroboros_cyclic_recoveryMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * ouroboros_cyclic_recoveryUnitCostWei then none
  else if st.totalSupply + amount > ouroboros_cyclic_recoveryMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def ouroboros_cyclic_recoveryAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
