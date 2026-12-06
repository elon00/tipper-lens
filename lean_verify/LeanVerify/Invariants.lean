import LeanVerify.Transitions
namespace LeanVerify
def tipper_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tipper_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
