import LeanVerify.Transitions
namespace LeanVerify
def guilderSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= guilderMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
