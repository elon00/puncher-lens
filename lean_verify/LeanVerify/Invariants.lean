import LeanVerify.Transitions
namespace LeanVerify
def puncher_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= puncher_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
