import LeanVerify.Transitions
namespace LeanVerify
def anonid_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anonid_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
