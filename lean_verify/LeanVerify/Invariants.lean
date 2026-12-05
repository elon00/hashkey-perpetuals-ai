import LeanVerify.Transitions
namespace LeanVerify
def hashkey_perpetuals_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_perpetuals_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
