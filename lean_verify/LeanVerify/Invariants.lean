import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_arbitrum_stylus_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_arbitrum_stylus_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
