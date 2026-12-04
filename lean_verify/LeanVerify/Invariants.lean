import LeanVerify.Transitions
namespace LeanVerify
def fixxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fixxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
