import LeanVerify.Transitions
namespace LeanVerify
def kyber_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kyber_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
