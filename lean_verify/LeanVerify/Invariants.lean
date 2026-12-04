import LeanVerify.Transitions
namespace LeanVerify
def scoutSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= scoutMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
