import LeanVerify.Transitions
namespace LeanVerify
def wireSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wireMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
