import LeanVerify.Transitions
namespace LeanVerify
def stakezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stakezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
