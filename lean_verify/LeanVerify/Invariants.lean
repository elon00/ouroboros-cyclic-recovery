import LeanVerify.Transitions
namespace LeanVerify
def ouroboros_cyclic_recoverySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ouroboros_cyclic_recoveryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
