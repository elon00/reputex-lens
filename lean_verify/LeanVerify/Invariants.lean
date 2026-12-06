import LeanVerify.Transitions
namespace LeanVerify
def reputex_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= reputex_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
