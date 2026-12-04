import LeanVerify.Transitions
namespace LeanVerify
def drossSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= drossMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
