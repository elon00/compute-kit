import LeanVerify.Transitions
namespace LeanVerify
def compute_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compute_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
