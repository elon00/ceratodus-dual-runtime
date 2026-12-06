import LeanVerify.Transitions
namespace LeanVerify
def ceratodus_dual_runtimeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ceratodus_dual_runtimeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
