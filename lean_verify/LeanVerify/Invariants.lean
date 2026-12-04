import LeanVerify.Transitions
namespace LeanVerify
def inferxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= inferxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
