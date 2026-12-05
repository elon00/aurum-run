import LeanVerify.Transitions
namespace LeanVerify
def aurum_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aurum_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
