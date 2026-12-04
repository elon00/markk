import LeanVerify.Transitions
namespace LeanVerify
def markkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= markkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
