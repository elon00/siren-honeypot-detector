import LeanVerify.Transitions
namespace LeanVerify
def siren_honeypot_detectorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= siren_honeypot_detectorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
