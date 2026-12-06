import LeanVerify.Transitions
namespace LeanVerify
def socgate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= socgate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
