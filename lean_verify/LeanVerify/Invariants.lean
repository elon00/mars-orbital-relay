import LeanVerify.Transitions
namespace LeanVerify
def mars_orbital_relaySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mars_orbital_relayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
