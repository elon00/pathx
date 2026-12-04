import LeanVerify.Transitions
namespace LeanVerify
def pathxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pathxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
