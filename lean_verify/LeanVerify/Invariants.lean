import LeanVerify.Transitions
namespace LeanVerify
def multirisk_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multirisk_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
