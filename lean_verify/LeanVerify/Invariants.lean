import LeanVerify.Transitions
namespace LeanVerify
def syndicSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= syndicMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
