import LeanVerify.Transitions
namespace LeanVerify
def genpack_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= genpack_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
