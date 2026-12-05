import LeanVerify.Transitions
namespace LeanVerify
def omniverse_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omniverse_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
