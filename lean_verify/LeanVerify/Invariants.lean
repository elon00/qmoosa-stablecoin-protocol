import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_stablecoin_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_stablecoin_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
