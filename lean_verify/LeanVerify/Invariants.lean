import LeanVerify.Transitions
namespace LeanVerify
def celest_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= celest_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
