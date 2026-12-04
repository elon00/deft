import LeanVerify.Transitions
namespace LeanVerify
def deftSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= deftMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
